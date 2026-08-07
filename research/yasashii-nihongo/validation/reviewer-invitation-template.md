# Qualified reviewer invitation template

[DESIGN PROPOSAL] Complete and approve this invitation before use. Sending it would be an external action and has not occurred.

## Required invitation fields

```yaml
inviting_institution: REQUIRED
study_owner: REQUIRED
study_id: YN-FORM-2026-01
case_ids_and_domain: REQUIRED
why_this_reviewer_was_selected: REQUIRED
review_scope_and_out_of_scope: REQUIRED
authoritative_sources_supplied: REQUIRED
expected_work_and_schedule: REQUIRED
compensation_and_expenses: REQUIRED
conflict_and_independence_process: REQUIRED
data_and_attribution_choice: REQUIRED
signed_record_method: REQUIRED
questions_or_complaints_contact: REQUIRED
```

## Japanese draft

[DESIGN PROPOSAL]

件名：やさしい日本語の事例に関する専門レビューのお願い

私たちは、やさしい日本語の作成・確認方法を研究しています。現在、事例はすべて作成例であり、実際の利用者による確認や、専門家による承認はまだありません。

今回、`［分野・事例ID］`について、`［依頼する専門性］`の立場からレビューをお願いしたいと考えています。日本語が簡単かどうかだけではなく、次の点をご確認いただきます。

- 元の情報と書き換えた情報が正確か
- 条件、例外、期限、権利、危険、選択、未確定情報が変わっていないか
- 必ずすること、してはいけないこと、してもよいことなどの強さが変わっていないか
- 専門用語を残す、説明する、言い換える、追加する、削除する、のどれが適切か
- 現在の制度・手順・相談先に合っているか
- 作成例として利用者調査に出してよいか

レビューには、元の文、書き換え案、意味の一覧、想定する利用者・場面、現在の出典、記録用の様式をお送りします。

この依頼は、製品や研究全体への推薦・保証を求めるものではありません。判断できない項目は「不明」「別の専門家が必要」と記録できます。利益相反や担当範囲も記録します。

謝礼、期限、個人名・所属の公開範囲、署名記録の保存方法、質問・苦情の連絡先は、完成版の招待文に記載します。

## Attachment checklist

[DESIGN PROPOSAL]

- approved invitation and reviewer information/privacy notice;
- relevant rows from `pilot-manifest.json`;
- exact case objects from `examples.jsonl` and corpus hash;
- current authoritative sources supplied by the owner;
- `failure-taxonomy.md` severity/code reference;
- `domain-review-guide.md`;
- blank record conforming to `domain-review.schema.json`;
- secure return and signed-attestation instructions.
