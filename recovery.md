# Инструкция по восстановлению после сбоя
1. Перевести Reverse Proxy в режим обслуживания.
2. Выполнить откат: `git checkout <previous_stable_tag>`.
3. Восстановить дамп БД с узла резервных копий: `pg_restore -d uvd_activity backup.dump`.
4. Запустить сервисы: `./scripts/deploy.sh`.
