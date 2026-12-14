import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { ajax } from "discourse/lib/ajax";
import getURL from "discourse/lib/get-url";
import { settings } from "virtual:theme";

export default class FyersSearchTrendingTopics extends Component {
  @tracked topics = [];
  @tracked loading = true;

  constructor(owner, args) {
    super(owner, args);
    this.loadTopics();
  }

  get hasEmptySearchTerm() {
    return !this.args.outletArgs?.searchTerm?.trim();
  }

  get sectionTitle() {
    return settings.section_title || "Trending Topics";
  }

  async loadTopics() {
    const ids = (settings.trending_topic_ids || "")
      .split(",")
      .map((id) => id.trim())
      .filter((id) => /^\d+$/.test(id))
      .slice(0, Math.min(6, Number(settings.max_topics) || 6));

    if (!ids.length) {
      this.loading = false;
      return;
    }

    const results = await Promise.all(
      ids.map(async (id) => {
        try {
          const topic = await ajax(getURL(`/t/${id}.json`));
          if (Number(topic?.id) !== Number(id) || !topic?.title || !topic?.slug) {
            return null;
          }

          return {
            id: topic.id,
            title: topic.title,
            category: topic.category_name || "",
            url: getURL(`/t/${topic.slug}/${topic.id}`),
          };
        } catch (error) {
          // eslint-disable-next-line no-console
          console.error(`[FYERS Search Trending] Could not load topic ${id}`, error);
          return null;
        }
      })
    );

    this.topics = results.filter(Boolean);
    this.loading = false;
  }

  <template>
    {{#if this.hasEmptySearchTerm}}
      {{#if this.topics.length}}
        <section class="fyers-search-trending" aria-label={{this.sectionTitle}}>
          <div class="fyers-search-trending-heading">
            <span class="d-icon d-icon-chart-line" aria-hidden="true"></span>
            <span>{{this.sectionTitle}}</span>
          </div>
          <ul class="fyers-search-trending-list">
            {{#each this.topics as |topic|}}
              <li>
                <a href={{topic.url}} class="fyers-search-trending-link">
                  <svg class="fyers-search-trending-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false">
                    <path d="M3 17L9 11L13 15L21 7" />
                    <path d="M15 7H21V13" />
                  </svg>
                  <span class="fyers-search-trending-content">
                    <span class="fyers-search-trending-title">{{topic.title}}</span>
                    {{#if topic.category}}
                      <span class="fyers-search-trending-category">{{topic.category}}</span>
                    {{/if}}
                  </span>
                </a>
              </li>
            {{/each}}
          </ul>
        </section>
      {{else if this.loading}}
        <div class="fyers-search-trending-loading">Loading trending topics…</div>
      {{/if}}
    {{/if}}
  </template>
}
