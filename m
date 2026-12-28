Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469529;
	b=rlf8hDG/Dx2MBghzhksMrvkRVvSq/xVGuzmzrTyTveCP0mxVem5TNdMl8FSxq2f7pmqk
	 JqRWd/SV+mWJo7TYQoXoNgUG6Ke97tQOKNiUCopz3nrK0zp14hJMzM6dod4ek4BEL8sSn
	 sTsmwbEmbczorqFZ5lnMGea8z4wrM2LtLMRL4L90hCMBXnzSHv35C7pC7TkloV0p0PVuW
	 hxq3mY/2KPBzm3beDVkR2r5xarg+fA89Wl71NoC7R9GmIzGGFvA6rcG04vGTVqQZRiv0f
	 I+hBPw4XuKVahVelA5M2/pqKAQ18KXg3BZw+XTlmbSXIxe0M6e+lSq33719q65kpu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
	b=uiL8OPb+iLWNmXIcK8OXJVMcG95hHJ1wZZE4RzUk7m3hA3MdYkRizntDNQJeINLrXHOV
	 bgWkP2fzGrfRHOj+78gAyrD0WPt2NSZZZp3sLyccBQh3xemRHJwMu3U9lFSVUQgfEJjdZ
	 DyCpmusVmF9SV/RU6PkLQxPzwBSRvHW9rmvQYLv+IU7/cYTAQ0mfwCxOsM/TTnk1DRMQ0
	 CXcgFANZdjFP5k6THVObmt0cgD2Pfs5zFq4ikd/DgfKy15s7MuUSmj3nL8rcHH8q2xRab
	 NJ7RAm+mr7xAOqyCSrNAfy5dFau8S7hFJ6Ho2thKSN6q47CZZPlwGPkNKFIJ2DF8n+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xnnW38Bj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E49606A68D
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 14:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E49606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xnnW38Bj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so31809905e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469527; x=1799074327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=xnnW38BjjizIcg3ccypHBVC+fBSjZ3oE9BjbT3CEhHpdbqApHHqRnPGdkNXw7sRMbo
         r+xIubOKoNViE23BJ0t35I15NUh0XSlBUSV9ZcUAdDBDpSAMgHvfYN3Fj3DfHi/ch0tK
         H62cGmtR/wuXD/SsQi0XnBKNnXOs3lTDZ25LInOCzIugpWF8PjnQkJdt2dUCrxw/Cr/r
         /jWq/cKVZL88wU4Fgfjrnq6cIiM4PxNnrdY3zp5gGOgHY4Y1cfmmdfh94YnS+x0/wjHs
         gMzGg/xkx0Sx7vhnzeab7TFv971Og+ppZJa3NesSqYR4VmNNXbMaZkD3VNI09JgtSvYv
         n0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469527; x=1799074327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=qpsht+fvLpL5F0+UYP5FLRsAHgJQXJTBOhTAntOuGN87LeGfZKhNMZx7qC86J+c7fZ
         nRLYcz4wHj7DMBA70VmpKCZU8FWb15ZkrVDch18Uaf/RFSL9PbtDbsC3Waep9d5L5Fkd
         eA2k4iKqQE1q/NIDo0OCnDUQpCaRoA5HiS8i2oYwU2p4sBiyzN7EI66+IhQzj9v7WwHw
         gX670upxqf0yzuaHr6lewpnBxMTdSWsdd1gPlm6asc3PgO9EF+J+BKbKLi0cw6rNJPvZ
         1gdwUZppXwTM4m3sAhCnC6LMZCIlJOYD+36Z3sL6OxxiZX4w6rF1bcxkcEaeICE+Pe9x
         /5kw==
X-Forwarded-Encrypted: i=1; AL+hErGmnKPGYw3q3py3o+CloMQbgpsjWHajbmD7fPtxb3scQDSsIfoIx+PwCkUl7e76UDH/Mnrhz7jYu/EZpaMz@vger.kernel.org
X-Gm-Message-State: AB4q+uG+0t/labC8XMkq7FiNBO+Yu0tgTTsZG3CP/OPxSnvb2S4nhPJA
	dOMStQ9JDdKYH+XPFPcMG8Pk3OwIVYW0JZxm3zZ0tjp6Tn4YAPT1p9YkLbNCciI4jV2TanbXOpC
	pqdwyq6U=
X-Gm-Gg: AZFdTZdLuvzIqzeL5KjeBdj79BtzDXpkAxfZAhDT7HvI/Oz7awnOCb/bobcqhrYWUah
	aWarBfAeY6zCvw/KaDGhwCWEY+DqvxzKLvV5y0uJ/ZTqC39GyvpeQV1VFVljuzPfYidN6sDgHQu
	Ae43or/5COypNXkBHxz1V7UrN/oJbFGBL7WPGfufzFtMcYRG2YH14Rs6qJNYpnQvAq8EdtGZcLe
	+RWSF937PGlj6vSUEyiH66sVivfNIfnMittIGxrh1iQ3Wsz9ch7zBuE12qb0bEHDfAO/L1InA10
	cPQm7Bc9DAyGofrdcG/+8ftAHAHLxxZL+FJ5/GZTGCMVfCl4twXmGMfh9qNg4jnh7eIuYKfACCf
	QkQNiKtw730wrSPYvuKoT5lRb5RLPqh3ZAf1bPPNxUjxBBiDqRCpE7MjtV8xpTyqu3K0kbvQquq
	k0zbOuxhwO7w3BoC7oc93QuqYt0RdvmR4VR7bJX7RsN/b1AvThTVzARv7u5hqt8B8L1+GAGuaWr
	TEBRI5OwE4FjxTT3N93dXTisYW7m6KkZMEis6hbSWsT9w6h0i71bHhhs6wh7U+CgopKXfFQj21A
	FIjPrVoNWPLBNftUfy2GGkQTYZlsJWqDvUz7GjKFTwpz/m0rt5Ob1p+7f3lj
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr302025975e9.17.1798469527632;
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:49 +0100
Subject: [PATCH 1/7] ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM
 port and clock IDs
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
Message-Id: <20261228-qdsp6-pcm-v1-1-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add DAI IDs for the primary through senary PCM interfaces supported by
Q6AFE. Each interface has separate RX and TX ports, similar to MI2S and
TDM. The binding already defines bit clock IDs for the first five PCM
interfaces. Add IDs for the internal and external bit clocks of the senary
interface so DT consumers can request them as well.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
index e6c792d9312f..c690941125d2 100644
--- a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
+++ b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
@@ -208,6 +208,18 @@
 #define AIF_TDM_TX_11		202
 #define AIF_TDM_RX_12		203
 #define AIF_TDM_TX_12		204
+#define PRIMARY_PCM_RX		205
+#define PRIMARY_PCM_TX		206
+#define SECONDARY_PCM_RX	207
+#define SECONDARY_PCM_TX	208
+#define TERTIARY_PCM_RX		209
+#define TERTIARY_PCM_TX		210
+#define QUATERNARY_PCM_RX	211
+#define QUATERNARY_PCM_TX	212
+#define QUINARY_PCM_RX		213
+#define QUINARY_PCM_TX		214
+#define SENARY_PCM_RX		215
+#define SENARY_PCM_TX		216
 
 #define LPASS_CLK_ID_PRI_MI2S_IBIT	1
 #define LPASS_CLK_ID_PRI_MI2S_EBIT	2
@@ -318,6 +330,9 @@
 #define LPASS_CLK_ID_VA_QAIF_IF0_IBIT	97
 #define LPASS_CLK_ID_VA_QAIF_IF0_EBIT	98
 
+#define LPASS_CLK_ID_SEN_PCM_IBIT	99
+#define LPASS_CLK_ID_SEN_PCM_EBIT	100
+
 #define LPASS_HW_AVTIMER_VOTE		101
 #define LPASS_HW_MACRO_VOTE		102
 #define LPASS_HW_DCODEC_VOTE		103

-- 
2.56.1

