Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399613;
	b=u2krMgzGiiu3t9lDG/o+/d2t5GtuGZ18QAiuk018A8bKMI3VohhBgrLhbV5V6P+QPas1
	 sHY/kTZ3okqPeHWBk9Jwdxj9/vyGi5mm5JytnN/pUKFDQx6T78gLiKFkQO9pQvSg/fkw3
	 AJ7CYzqpBb5JuXW5FI+q1vFmzZtVaLFpf00JEpYWwdqoqFi5rPqVD7DsiUGceq3dJS7Dr
	 LC0Ly1zoi2eDPfF58dVeVIFP8l+Ly+v5w3gzJ0ekIfOzZ1gRdE0mlMc/tq4YyfFOCWM+0
	 ot6Ys0oACV8E4v60qswF4WvT4SyvToWAltXETtDSBYku7bAWIvKeOHtf50J2oA9Q6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
	b=ZxllG+r4TSl9PL27HnpoL5Gj0w0okj8XxIrs0rKHLfwl8zJdkxQzBNKMhO2KzbFUK4nu
	 uU8Px3Sg2nReXIvXhSy33GYlzSPmqKOBCqcUsmwVeTR9e5XBMWsvsip5PKAHKVf1MrrtO
	 fi6MstuHOl2VO8kV30QqLEAGR7NluVt6bos13byJ0l0ZAhuRK5MuSziDdL+nAoFKPsr4v
	 YX5nA6h/a0Z8m+JPt4ZT6BLoTiSeNd28MuooTzch8xSDt8DL27Nd4T3sw/ammkmU9rSGG
	 U9pEmxv7hu635vHhSHVzwfeRXfPnRZMSvMxtvucRZfdnKQojJtu68nS2egC50vPqRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DE860A382F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DE860A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PlYEJUH8
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a357b1c649so655918f8f.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399612; x=1797004412; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=PlYEJUH8EVw5Q1/9RnFPrcvf2yOZhXQDq99edlHSd80gA2j27iYQv5JhsqSs5+wrGg
         KgSkzl7oCs375e6shKpOBTuFfs2/AAA1u3fmrQ2cszMEXQV7ZBHTD61N53XGVo0r4k8E
         K2sVA4tU5a25qh4iaV0IuLoeogkWEXasKoqi48tF6ymNhM+1JT834/pKJhee6tQVhk11
         xuHUJpN7J4k2laK5cwP7pb9qgR13xFWYVDRkge0oaLEqk6kgNMruIlNe+BPCqaoYXZkU
         LlWkHGYjXIPKPo0bWola1TvOahPpL2H7coH03X4KqIYdvK3WI75uB0dJNI4nlyggfNsF
         hjzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399612; x=1797004412;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU00y6ZXZp2/m5IiYMuEoa3EZ2Cw1dtKHvVqjAksugM=;
        b=ACB/EAyEvoyyXJonLOJ7fIJrIC6G137KQn13XzIVmLTMR5C0e0T6pXEn9fGdYaqTLF
         Wxz1oM3xG3sRHtmIW8SuRj0KEIW0yQK1MlpAMjOtnOm/xRynkOGA2QMLjtSOJGclB1bR
         UORtYSK/i1PYdA74850MSDqU8QujR6hEZuzFQZfKL14P7f/bEHAteORnSc3U6VxXxqlD
         pNcdSKPeos+6XBoOD0rls//7AwJWZWlaEkqMICG6riwZjNx6sPiH0U58/fRTt88/MD1U
         bC3qr6Lrz7xyoFmRWXw8QMvelt0TDgna3787qgvFROTc6NTZ/XwVnru/1o5WjXFotIg1
         YJOg==
X-Forwarded-Encrypted: i=1; AL+hErGbmd/7yzsGpPHxNj9MREKNIFG/GFXePtJcvgH4e4TKObD86why0JOHP0NIz4qAB7MqR1ISJ4/XFBhT8jvj@vger.kernel.org
X-Gm-Message-State: AB4q+uEIUF6J+RTf3LqbWLA4jAOuO79+G39C1a5p2kruqCIcq5GN99cJ
	vv/oSdISMER2H+/1LXss2P1KdevzUTB3txILMBDafhzoFjRK7auHXrExjpHXY9m5e7w=
X-Gm-Gg: AZFdTZeurC4RNJKY2wfWQxdUF3B/YQ+Yc4X60xPCXMXbdGAS0af+L9EH1uHxoPXKmEA
	UNB0/DWiuiI5ahdzJ30/Wj+HWu29OOlR4l6722Urzybg9ABVKGSfjGlgoTIewdTotnHU0j2BhWD
	UsIyV09FYIvhMKNqKUp8V6CRhoYE/h93pZt+JAfnZmKMFES/NUw3CTZ3Tnmc5Ef4IXJjJXrJAmg
	Nyk1wfMhVoYIbqhYZNwvYS5DZOIiCGfqRXmSZe2JDRJnIAszhv6ggnCZgl8CgFom/w5uoABaO60
	HB60HvkpiUC3rCu6ANCiwaOWc/UGi3pyP1dzLIZtXL46LJ+enZ+ok6gOvQY7gttTYUdY4QlkEpQ
	15eaxrXFQ93NCKZ/l4DHBMzjnEmhenj6AKKhTYOKGO658DHbMBxtkmam6h7AOlqGqETcOFAvr6+
	XHc20Az/Mr1kkXdVtXN+AqGL/Q8uTVSvvW64uj886pXmlI+sPvrq7VJCzaJ6FvfgUIDe/v/aNW4
	sZwJ7L8k7Gvxkz44ayDoxgm7e0lbNSwnGH5ioKIFvrf8a9/IyIvbYG5yA0cMdoESo5VG2rftlRo
	mzp2ju+ZIKOO8L7AH1lPk5c+7GZrtj3+JZUt7ny45wWMTFeOxA==
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr3096847f8f.19.1796399611831;
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:31 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:18 +0100
Subject: [PATCH v3 10/19] ASoC: qcom: lpass-cdc-dma: add support for WSA
 codec DMA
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
Message-Id: <20261204-topic-sm8650-el2-v3-10-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4127;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=/ovRO+UOcxnf5QLSf5azXxbgOEDV96r9W1Eg013mBDQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHtQ9w7bOfrRium9xJPq2v9CN3pK/P3xqrxdCrf
 qHDK7x2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7QAKCRB33NvayMhJ0YWVD/
 4szrNsEuWzaEfWVn1XqpuYuKczTSmW6Atj6vOb6Ah49FdzLegNRxyZtaMkkh+8ngHycfZjNuIUPvV5
 QkUyHvlzSDqSnEFq/2YXJKkxLFshKjtKJDdhwSZMY1owgMFDPE0+a8Psyr4SlUw8WR/QraqZ1sULKf
 F+JBUV5vmSWIrVcVNfo+WDBvoc8+39ILH9YaXA4reYo9SEl4Lmo03xZnTjabu6k4k2ECy1OquTlW34
 mcF/ypVmAInavJVrCxPe1q/LrNb4zmGKd2Zc8EOdG49S2D+QItf/Egd0D5d4lmtiT+CTFUi4DuRN0s
 ylPcV/oYRAPn3cEasBCH+JSvpytYNhzGQaPE3bf4z3vUO+gUtOWrcNJvoPBBv2h3l0yOiEbiYtgDQd
 9D8oHWF7b891OH7mdkJKVrsv4aPlTRAIgfvzUI/b2pgaHNB9f1ES88BDbAioS/s/sPcxG/LTTeUMgi
 i2XoS4dyLgPQ75ppBv21aQHmhLcTwRebLZWXVl5azsgg8AE6Bjq7K3uFTP6BhlPz1QH7QpdsXopJp3
 P4YADKDgjpRo4KmVD1ARzTawirmY2nteY5dsKVcHZswUu76V5muA6H/GsYygs5pgCBxCIkfkZDihKK
 oRQokWU6SSKDMpxkkW8045W88zu/DMvOyllpEkW6Ikwf9gNGYbab+W6oVRfQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the plumbing for the WSA interface in the lpass codec
DMA driver.

The WSA interface uses the same LPM buffer as RXTX and
need to enable more LPM codec mem clocks.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cdc-dma.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/sound/soc/qcom/lpass-cdc-dma.c b/sound/soc/qcom/lpass-cdc-dma.c
index 2dc8c75c4bf0..d7f85a4f9d99 100644
--- a/sound/soc/qcom/lpass-cdc-dma.c
+++ b/sound/soc/qcom/lpass-cdc-dma.c
@@ -54,6 +54,14 @@ static void __lpass_get_dmactl_handle(struct snd_pcm_substream *substream, struc
 		*dmactl = drvdata->va_wr_dmactl;
 		*id = pcm_data->dma_ch - v->va_wrdma_channel_start;
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+		*dmactl = drvdata->wsa_rd_dmactl;
+		*id = pcm_data->dma_ch;
+		break;
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		*dmactl = drvdata->wsa_wr_dmactl;
+		*id = pcm_data->dma_ch - v->wsa_wrdma_channel_start;
+		break;
 	default:
 		dev_err(soc_runtime->dev, "invalid dai id for dma ctl: %d\n", dai_id);
 		break;
@@ -68,49 +76,68 @@ static int __lpass_get_codec_dma_intf_type(int dai_id)
 	case LPASS_CDC_DMA_RX0:
 	case LPASS_CDC_DMA_TX0:
 	case LPASS_CDC_DMA_VA_TX0:
+	case LPASS_CDC_DMA_WSA_TX0:
+	case LPASS_CDC_DMA_WSA_RX0:
 		ret = LPASS_CDC_DMA_INTERFACE1;
 		break;
 	case LPASS_CDC_DMA_RX1:
 	case LPASS_CDC_DMA_TX1:
 	case LPASS_CDC_DMA_VA_TX1:
+	case LPASS_CDC_DMA_WSA_RX1:
+	case LPASS_CDC_DMA_WSA_TX1:
 		ret = LPASS_CDC_DMA_INTERFACE2;
 		break;
 	case LPASS_CDC_DMA_RX2:
 	case LPASS_CDC_DMA_TX2:
 	case LPASS_CDC_DMA_VA_TX2:
+	case LPASS_CDC_DMA_WSA_RX2:
+	case LPASS_CDC_DMA_WSA_TX2:
 		ret = LPASS_CDC_DMA_INTERFACE3;
 		break;
 	case LPASS_CDC_DMA_RX3:
 	case LPASS_CDC_DMA_TX3:
 	case LPASS_CDC_DMA_VA_TX3:
+	case LPASS_CDC_DMA_WSA_RX3:
+	case LPASS_CDC_DMA_WSA_TX3:
 		ret = LPASS_CDC_DMA_INTERFACE4;
 		break;
 	case LPASS_CDC_DMA_RX4:
 	case LPASS_CDC_DMA_TX4:
 	case LPASS_CDC_DMA_VA_TX4:
+	case LPASS_CDC_DMA_WSA_RX4:
+	case LPASS_CDC_DMA_WSA_TX4:
 		ret = LPASS_CDC_DMA_INTERFACE5;
 		break;
 	case LPASS_CDC_DMA_RX5:
 	case LPASS_CDC_DMA_TX5:
 	case LPASS_CDC_DMA_VA_TX5:
+	case LPASS_CDC_DMA_WSA_RX5:
+	case LPASS_CDC_DMA_WSA_TX5:
 		ret = LPASS_CDC_DMA_INTERFACE6;
 		break;
 	case LPASS_CDC_DMA_RX6:
 	case LPASS_CDC_DMA_TX6:
 	case LPASS_CDC_DMA_VA_TX6:
+	case LPASS_CDC_DMA_WSA_RX6:
+	case LPASS_CDC_DMA_WSA_TX6:
 		ret = LPASS_CDC_DMA_INTERFACE7;
 		break;
 	case LPASS_CDC_DMA_RX7:
 	case LPASS_CDC_DMA_TX7:
 	case LPASS_CDC_DMA_VA_TX7:
+	case LPASS_CDC_DMA_WSA_RX7:
+	case LPASS_CDC_DMA_WSA_TX7:
 		ret = LPASS_CDC_DMA_INTERFACE8;
 		break;
 	case LPASS_CDC_DMA_RX8:
 	case LPASS_CDC_DMA_TX8:
 	case LPASS_CDC_DMA_VA_TX8:
+	case LPASS_CDC_DMA_WSA_RX8:
+	case LPASS_CDC_DMA_WSA_TX8:
 		ret = LPASS_CDC_DMA_INTERFACE9;
 		break;
 	case LPASS_CDC_DMA_RX9:
+	case LPASS_CDC_DMA_WSA_RX9:
 		ret  = LPASS_CDC_DMA_INTERFACE10;
 		break;
 	default:
@@ -184,6 +211,11 @@ static int lpass_cdc_dma_daiops_startup(struct snd_pcm_substream *substream,
 		clk_set_rate(drvdata->va_mem0, CODEC_MEM_HZ_NORMAL);
 		clk_prepare_enable(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_set_rate(drvdata->codec_mem1, CODEC_MEM_HZ_NORMAL);
+		clk_prepare_enable(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;
@@ -205,6 +237,10 @@ static void lpass_cdc_dma_daiops_shutdown(struct snd_pcm_substream *substream,
 	case LPASS_CDC_DMA_VA_TX0 ... LPASS_CDC_DMA_VA_TX0:
 		clk_disable_unprepare(drvdata->va_mem0);
 		break;
+	case LPASS_CDC_DMA_WSA_RX0 ... LPASS_CDC_DMA_WSA_RX9:
+	case LPASS_CDC_DMA_WSA_TX0 ... LPASS_CDC_DMA_WSA_TX8:
+		clk_disable_unprepare(drvdata->codec_mem1);
+		break;
 	default:
 		dev_err(soc_runtime->dev, "%s: invalid  interface: %d\n", __func__, dai->id);
 		break;

-- 
2.34.1

