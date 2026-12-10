Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913578;
	b=22qiM9Fu7WARAGlAlNZrgCa7jMhscEDcWUleVAoAaQt66mDwLuuKYbHzYcDCnDh/r2xn
	 pHD/1TTdicKNQx545joAufSy71mOEBjkYbSycJ9R7kQ20f//vf8Rnn3NSLawI9PUOD86n
	 kpUaPXmRlXMdgbckHPuK938D7x6H2oq82XV1PjU6+J+3VhXf5w0+5GD+YjIyarPUgu7Ip
	 Sd40DQxmpGESlXpsMrndfm6lFuf7sckRVnr1/P+XW4RVYXyMlfwSFObPzdOWhxOaGyvBX
	 1ZitFBB6jksy61fBI19RzcslvcDvpKV/iOyBVUAfq8vj6tpCzrwP9EwSNq4iRI2ihhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JiQ4JdknILBbgaTi/rg1WkxtX0mjwylWoKhyifxDpHA=;
	b=Ir8YXWWl1T14IHjUdvrOzhvS5asROrluRyu2cdNIXsxR72Alpw+D6shG2fFVQxECMNCP
	 KkQDB/4c/qEDOHUglHais5Uey8DfC/c4qe5cQpLGBVmD2XqMgT+iG1iYkzP6Zr2MnFo55
	 Y7TibCtcaU2jSB249kH5Jkq+b0UXJeyAtltV7Pb8N+sG9mrzz3y23KtitnLKleACuwsxr
	 p/nfMA2y+MugMNtT7yT6X6UlulwguXsv8lE5vpmrjvixwpxy7aoUhBCLH/x+XlxThKczZ
	 JmisYSjxbJGhXljQPhWKedP2/p3EJfApY9A2bMIUEsRroL/5USLi2aH6tNMliTrTLxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Id7gZ+if;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4449E606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4449E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Id7gZ+if
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19508865e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913577; x=1797518377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiQ4JdknILBbgaTi/rg1WkxtX0mjwylWoKhyifxDpHA=;
        b=Id7gZ+if/Lsc+/dLTRCWWfqbZ+8QLdhWy1yyQTemh92XTOJOITXpdABJa99OEnuVF6
         Z/Ft/YQ1e3x14UTncX6Q1YsxwFoPY827XOQ97UEbOcdgjWv5NlzEsuO5vhmIcqH3MUXY
         zl1IZuF5ptAGHyGeo01v4kihzQdVPx5fvj9x4wTipfmng69nZKG0uIOfch+haaGqWjHS
         K85Y//EdsBKYC/wNmA9jtyNYDwirtGluH1ysYuVu+VNYDrcDFQ1YFH541y/8IsgOXeoc
         mAMnP2crLoiyyX2qgQu5HCSVfE37FNm2pIUAJtlbTeFbvOftYn61UQQc66j2al0QUmbr
         MBVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913577; x=1797518377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JiQ4JdknILBbgaTi/rg1WkxtX0mjwylWoKhyifxDpHA=;
        b=zRkBxDgT0n7bD0IU39R/v7zx6yu4ZGZnFtBhAZqPmxk/dKLb+MSylvHx+17Un+Rfyp
         VjK3G6t6bJSdcojwSPFLmyWEyBdGL7eXlHqRKRfEpjd37yH8zPWKZWJj6sqn/2m7Iuvq
         d/reNWgjMAYQWTAOTHAXLqiTRzgr1y6Tthd3emFOrggxiWesYQ2REGLG2zGhbNNiM0lz
         1LGEiCijsRhMLF68DJnohJfazO3eVWcoTOQk/mRy64rl4mO5RiDFtpYDx4Iqa/k7SBHQ
         5AvKCYJ8wxHiJQQyuIl+PRpefmmFnhQe2bTIY0XaNeGNgJlb66d3fOtl9zNn+vN4ZIH0
         TlTg==
X-Forwarded-Encrypted: i=1; AL+hErHMZ0Y2vK4WuIdBmckYdNvmSgq+XkwWwM8MDkasX52SMoYVP+5LiaRT9DgjoYCFn3H4XqW07Nz0UHmp68nj@vger.kernel.org
X-Gm-Message-State: AB4q+uGlzinio47PDevrw9+WlTqO9hIRklUteDwTEDCnNwx+E4EEzo9+
	0GglqOHj46Q567ZRsdfn3pfIBXYj22JawYV6PXhvyFo9YsbqLAEVwP+xZRg0ca75UC0=
X-Gm-Gg: AZFdTZcen4/IGinb30FU7eZRlHOJ+mcYEzWoEMq5+8bHNLOPLxanTI10e5YBl7yzbmB
	E+vkyrpmer9I1+YslhvhFvPOOZg3uDw5t+QFI12j1aC8HNHtiK+BySmO/eM8lzVJ1KY4jLun2zQ
	pQA5kgjUXhKCiNZm30E2amHo1d2/LJbcpKSZuT60EMDU6NaErbSVvQsVEE3NL4xPhoYjkDBjh07
	a3MQypVLpcu/fPIvLcXe83p2g3bFE30TEwrWl1NwyV2xaNdvYmuN9xH0M29P1jj6pJaT0r2svVX
	mGsruQt3trlRuF/k8LxHDvMTWW8V0vaXrAkuZ+FX/WL0gZahXljbgU7eBZW00u7bGeF07nzrTNW
	2HWqdlbJ4JPs0AIbMZnBcE6AzRwdOnaV7kZXAmeS6rguEE5I314AdF2s0fbeBGereBlpPqbC0xE
	noVaKBz+7Z9Bjp2W83YrmQfIN827BV377CUFLf6LMfAgkKys6kUiEwSfStWe/xTCwSePjCLICXn
	Drdu0Z+y7EkYQoTwE1Bmthc0STD5kBbvW/Kj0LQudPE+c/Txyuts/ykbUIwCNgg1q3mZc+rpVBR
	27MTPrFp57pikIpz8aeTbNKSZWdSYbWvzTY+fN4cT4QgaC1yTw==
X-Received: by 2002:adf:f4c7:0:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e04b4a1208mr8785719f8f.52.1796913576488;
        Thu, 10 Dec 2026 06:39:36 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:36 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:24 +0100
Subject: [PATCH 01/14] ASoC: qcom: identify lpass-cpu links by their cpu
 dai component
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-1-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3089;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Ij+M6W7sue3IMWdXaxJh2/ALLZHs7rzXPL6WTGNBJ5o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmgiwYnFtP3FRRszvacvzhSZYP8IhzjYbbhlNfF
 SR+EuJGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0dcmD/
 9ePDlZP2p6qPAkwSCJDyo6EQ9dpYyihsM7yTdl2EEldto49JRV+b56GQg/WvZ0xYQhrgB9tbO3uKMX
 sRTBMUVpIVnu+nT89SH+fMLgl3VUasqtjHnXzSrcTt6r42C2fjwz352ylXDhkI+KxRKs1O+AwxvQOC
 v4QTC3A9tQ8qX8+wfr4UxS3OPw/ufND8S5ry2kJYGrgd119n59er4J1OWdOp+rd90tNw556oLTOr0W
 K/ICfvcSjdrt/0TKGHb8lZU1Bqx+mGEDRRnYCH0BNfvyZJh/ECzrfH9YxHlFgjbocHxndg2CgbtURs
 kKU9n51y7quL8SW4PhXYVPeW8pcyxfqshNXw5D6/OVcrwNoSSEkvj2f13JkTmNlXGmzbF2pmOYPm8F
 A2S/J8cMc08QT2VAsay2gsoOF4DmEIKg8ZObSxGvRFBTeO5ooNQlgbxWW9EPILTjtCqcQiozR7Mk9/
 RHWRQNLdWwgU+b8PS+Kk/qQJxdfyoWn0/DmN2azkevC1JGzugKJyjswvWyiCebGHHr91wG67qardjN
 JcF2kqejZ+9iwltlAntvyync1L9oUxhZRABHN56YUeXlIZ9HZlyghT8Y2izDsVuAFZbdXWUY7Y8AF/
 C0P31JRTWG9kmOslIwhlQJOH/fbK2xCOAltSddp4JxSGvAqOXbQ8pVMJ/vTQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

qcom_snd_is_dsp_bypass_link() assumes that every link which is neither
a DPCM frontend nor a backend is an lpass-cpu link, but the QAIF links
used by the Shikra sound cards are plain CPU <-> codec links too and
use the DSP dai ids from qcom,q6dsp-lpass-ports.h.

This makes qcom_snd_is_sdw_dai() return false for the QAIF SoundWire
dais, leaving the SoundWire stream unallocated, and
qcom_snd_wcd_jack_setup() skips attaching the WCD headset jack.

Replace it with qcom_snd_is_lpass_cpu_link() which checks the cpu dai
component is the lpass-cpu one.

Fixes: 4bb8e8eb1f3c ("ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai")
Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250349@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c |  2 +-
 sound/soc/qcom/common.h | 10 ++++++----
 sound/soc/qcom/sdw.c    |  3 +--
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..9116297429ec 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -487,7 +487,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	if (rval)
 		return rval;
 
-	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+	if (qcom_snd_is_lpass_cpu_link(rtd)) {
 		switch (cpu_dai->id) {
 		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
 			break;
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 4d489db39356..dce66a9e5f70 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -34,12 +34,14 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 int qcom_snd_chmap_to_q6(unsigned int pos);
 
 /*
- * DSP Bypass links (lpass-cpu) are neither DPCM frontends nor backends,
- * their cpu dai ids overlap with the DSP dai ids.
+ * lpass-cpu links drive the LPASS interfaces without the DSP, their cpu dai
+ * ids come from qcom,lpass.h and overlap with the DSP dai ids.
  */
-static inline bool qcom_snd_is_dsp_bypass_link(struct snd_soc_pcm_runtime *rtd)
+static inline bool qcom_snd_is_lpass_cpu_link(struct snd_soc_pcm_runtime *rtd)
 {
-	return !rtd->dai_link->no_pcm && !rtd->dai_link->dynamic;
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+
+	return !strcmp(cpu_dai->component->driver->name, "lpass-cpu");
 }
 
 
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79788..c61dd9195175 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -13,8 +13,7 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
 
-	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
-	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+	if (qcom_snd_is_lpass_cpu_link(rtd)) {
 		switch (id) {
 		case LPASS_CDC_DMA_TX3:
 		case LPASS_CDC_DMA_RX0:

-- 
2.34.1

