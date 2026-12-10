Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913579;
	b=o5VhuYoLJWVnc19znOPMXI+qYGbA5fDCJ9lvzv0odlZB14fh7lZ8tnd429V2yDUF2ksb
	 jxT857C7kV2yiXBZRMcSKewUcI7eQc+vuepUO64yjYBlEs/IS6aFdwsimREQb4psa7jfJ
	 4T4mnCmw/6pVQ7zMTJmpxizdcJsS1s0jAiPEXxK5JO7LZvQrM3nTJXAo7EpoDSho0Npof
	 7a4RUXZwknjM6qHEXS+QsOqE8bKfB1iw3mQYZQmRvZuNiuL/tclc5sJHcXeKmH6Jba9C4
	 DDl2ZS7powsJKPJwrRoOKTIIPC51laED7U0ISp3kc+yXsJj8h5fZIdgVyKVyMTUlAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
	b=qT+L81r57l6AFV0xFduBKUn3Do7KSKCrk+vW+2TEbNG0CCRVzHojhW6iRE7JkNJentlU
	 OvGLs4TPQUDb8t3g0rMxmDFqBs2mwLSl9RpM+NESNMZAUQqIPLB2nMAf+GzC/D/KnZO0m
	 GQQ1K8/tdldMgLt303XnBkN8xeysGpH04wQUn1lOAtZKUN2nQH/+z7lbbTWszj4Vu/iSl
	 meB3eYJ7IKkU1cRwKWAk9LiUER2iPUVNpPe/kCev2fsNOZodJzXIfQjEIoZxA83i64BXg
	 lT1cSQJQpTbw67P+/7BnCAcifcSlayT2IiLsfdq0yJG0WpfmdM9sqgC1ooul+INJ90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Q6Beuc;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B82606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B82606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Q6Beuc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4354515e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913577; x=1797518377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
        b=p4Q6BeucFBXC3Pepz0QLuVrRJycTDXFHNgYlCxkrXSQtqknAx9Cr+8NFW/0gqXfk7A
         idKGEXNrdcC/V3QZk7TNqzTBEZ/HJiZQNFvooDUzwbDqmkxZaX3qAfuosrrOzk3q73QC
         CaCVP/kiaBQ91KkRklw6ONoyX7WRnHdUEbtHqZVqwrlk3ckagoP5VfpiXSHiVHxeF4nu
         u7bFIcDCB2apv74zn/G0JVAtyHsVcKgiVz0UWs2+HvFIHCBKKEhIAFBd+Gj+BsHWcPWd
         isJdNqFi7CcTqAK0DGLGBg4XVJUuHQz3EUAqd833swH5rvE4V0wjZteHM71WmfIFeVgT
         /Y7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913577; x=1797518377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
        b=b5pnZzpXzjrPRek+MYEgPsOFSWK2gTQgKpQkh2rk4oQGrZ9ELSkeEmQHb9P9Nz2jqY
         Xhd5C2SBNIXn7EeTQpue1YFpuMCUTUi2CVYYyEuD8IT7aZ5SQV+5NF6ll3uVjqsyOkOG
         r5LrXWVx0NTe4HQzynFg6lrTWKbaLvfBjpkdZf1k5+whMwLahBXys79UvYrAMtVuD37h
         gH0p/x+I8/preP4YKdNd6VsA/aa6QPqKvH9JBHt7qZSKv4tcnyeC3UAOEphrNp6kr0Im
         OnAlZ/v9/mKnbKhKFwuN6lSL4sBp03e0LqHBUuFkxS81H/Rc1B6IT+hvOCXNKPvTm7TC
         2Xcg==
X-Forwarded-Encrypted: i=1; AL+hErEn+dd8LzMiIb8OD7M7vUxjq/IA26R+yweumjjlZBypl918VDowqQ6c1Cx8zJVDqCLeX9u02zj4Hxu6xL6P@vger.kernel.org
X-Gm-Message-State: APuU4Z+CcevPfRh5MR3tC6mQclNOMbX11yYGQnGbOvFszDNHXEJOVkOW
	rwQu0JWkWavdlJqZ+y69Dxq6s5tpPl3wbjHTGWZcsJxYk+5JJNrdn0uh2LXPx9tAw+yqhwo0Jvr
	s95k1
X-Gm-Gg: AZFdTZde0uyyYGxhfXUqGIkQsVK8kbE8H8qF9az5tDoE2eJDxN+QA5sYh1zx5IA9LiV
	t/aHCUztfRXRMHMoyLrLg83Xxq2FsqNM4B3EEeIkpf7INVPt33ca1OZhp6xcuskupX+qPu198Q4
	0+gDFYV9H77W8O61C9r1CQ1NHvYUMYONMBGc8hwuBesE7iah/+fPAd1YVIfy4me4mjUt1RDNCpz
	teJz7Tqht8gKuiR1672fyCc0RHgWCfKoco57BP0dOMM4a98sSSDXZEdvjQnHoDjlGUBu3yia1Gm
	ah/V7lb4loSk7D2wxPMwt4gmjwxtVmkOhMTXkYApYo1JM+sNKWdLwTiV1zwAV2JyhveSc14nD7j
	LTjKAHBZiByLbhYFYZO8PxLCZXejuwEa3eluSjvZloNX1NVK9qr9S/crE1CYEGJwMMN+bISp5oF
	ufQHk0EkVjlGOpJ7yBuSzwEffC8iWeYH6JmrrctYe5ER/9iZ8IrfB+JPCisEF4O4hecekMrZ/5q
	se0WGADBBaalTm0InpIZ4YIquHM/Gm/BPiFjklNMvk3sVZ72n5QziwoDGBvpZAgRKVAQO5Hij+a
	L/O3tVzJxL1uZU+Xv6ueUIaatkAqnfQAbjK3CA6IUcNxHCYNidyVGoCUcAF3rCzwefQlpKA=
X-Received: by 2002:a05:600d:82e2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc1b81f05amr53638295e9.31.1796913577283;
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:25 +0100
Subject: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on exit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=sLZWS1P/bBMPoFJCtwcGHV/l4XAIljKHXqNaiF+Yyg8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmgQzeIpB6K0qyDa7+Sh6DQv0OwMFI4GpadLAF+
 EOgEo4aJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0RjcD/
 9rLDHm8kcD4WmMhRs995mlLzGo/jMwirLacGRoJNZNmGPGuxJkTZ+HbMrXCnF0MQMeU99FkqhV8S44
 m1V+9mLWUzyCXkfFNR5+MovXGbu/D7M40NLui4BosjXTCvkWqxXaJjIShwun9JWxBazqCMHDx2h1rY
 IJXtvHoDCeNvoUp0nGLBhNPGJWm3zV9CqeZDwFGcfLu45XcYehZ4Q4dz244LUQaqgmHiMnooaUHpbn
 ufw9gPdNh+gkv2n1G9XptIF4lyfjQnmVVFZAOnePcxCo8GT+Or6V0vjIi9rk2c1iJinsACjUDCy7B5
 nPycg+m5C7y2klHBx87OGPbZNG/4OxNssKuG3UbDGiM9FGiz4QxbAD4B3eQBGTqwHaOYdaBWuXHbyn
 lsCCFWNX91MtG+brsYYXQNmDdHlYV6+nGW8DSwXdhzwMtzHQOeeXkN7gNuwF8yMsmHtiF+vacLitKj
 2rVxFOPSUZ8OaSZpv6gybrQxJQ6Vu9ZtDqcdU7Kb++mTHCyfokJuKBbxxqzL1LlTWsgtbfdgKy/MHo
 ddROnp+B164WknuiJs2AUR0hS/kuJ+Egw7Vr+FyI9aFHhtoTllLTk1T7Te2MlJ8HObE+GrINnRsDcR
 2DuqijRt5TRrAl4Gehw5Zufk7qQRmW3qXLcn52Z3rKgYkGlWl+ObMEMqTWog==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The headset jack is freed with the card, but jack_setup is only reset
on exit for the links using the codec jack setup, so on a card rebind
qcom_snd_wcd_jack_setup() skips creating the jack again and attaches the
freed jack to the WCD codec.

Add qcom_snd_wcd_jack_cleanup() to detach the jack from the WCD codec
and reset jack_setup, and call it on exit for the links using the WCD
jack setup.

Fixes: 295aeea6646a ("ASoC: qcom: add machine driver for sc8280xp")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   |  9 +++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 15 ++++++++++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 9116297429ec..5a4c4dd1cb1c 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
 
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
+{
+	if (qcom_snd_is_wcd_jack_link(rtd))
+		qcom_snd_headset_jack_cleanup(rtd);
+
+	*jack_setup = false;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
+
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int dp_pcm_id)
 {
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index dce66a9e5f70..6ce8aeeb9ab8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -29,6 +29,7 @@ int qcom_snd_headset_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_headset_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_soc_jack *jack, bool *jack_setup);
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 int qcom_snd_chmap_to_q6(unsigned int pos);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..e6c95ff3e829 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -567,9 +567,22 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	const struct sc8280xp_dai_data *dai_data;
 
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
-	if (dai_data && dai_data->jack_setup == SC8280XP_JACK_SETUP_CODEC) {
+	if (!dai_data) {
+		if (data->priv->wcd_jack)
+			qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		return;
+	}
+
+	switch (dai_data->jack_setup) {
+	case SC8280XP_JACK_SETUP_CODEC:
 		qcom_snd_headset_jack_cleanup(rtd);
 		data->jack_setup = false;
+		break;
+	case SC8280XP_JACK_SETUP_WCD:
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		break;
+	default:
+		break;
 	}
 }
 

-- 
2.34.1

