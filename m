Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130747;
	b=ilXOhRz+hNn43Bt9q1YJYxop5OOKKW42P0nRhVb02CyEWeAE4ME2YPjL/ztFAP07+XZU
	 9LQtXEqUq8SF5VfeUQwKCSGdK7C50FhM+Ufak2eJT1n3Svdzzxn0IsBlKiK46yQBDWGIl
	 c9eX9P3YeykpUU4ft0+ClDC0GPHYnLJ7QJDcYLxCtPPgmW42woKgWYCTUAC/qVPGnNyAG
	 3lNC00pakbEwhgGT9WdyYonW8ivD2Ubzbx+Hs3hAkXCf16LZFNd/Ukqi+wmyRbdvCbigU
	 NzmXy/IJpwe+pxYmgNoI6JFM6CsCBcyXQViMHa/FBv0BTOwaKDvfO6GbhB7s9Z+vBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
	b=iA/sRgPmoKPwNFRg8jbaru1w78n3H9vR7HbVLQaPXZDFT+qXlkBlVepDM7bVow03eDSY
	 hv73q0+48WZ1tt1wJv3AQVAsuV9VYCVyij42MmD8zUZQVMDEDGH/XrUjVGTZePkNiHP/V
	 UR7LoNq5w1Oh3Et4XJ5xucHi+0OuHSGx7sXfIyFsPVlaV412wxjgpkWcKwtOq75ThWknS
	 XyZul4ka8MaseXQnPwidAPyNgvGXvpU/NUZk7moKUIx9U7bzC0qKbHxPlyeS6ywj/4syu
	 V0iEwV5kA5DZeNlqYpBPV7++yT7kRmLMEpwm6s9O8XuepG0fdR0UXtzUvZYDNSZT1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B02606A33F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B02606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=FqoPgt0Z
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso10491270f8f.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130745; x=1796735545; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=FqoPgt0ZTcDKXp3UMNmApu9O9Sv26NCUCOTBGTkO4eNqGds/7jU37vPp858Nxl0OoB
         mCs682dzhpu1zkJs6uwRFOVAkHBs/Po/5X80L0WzNB+sx3DVYEjo7fR23I8SyiVr4e5P
         ppfjZuOlH3XZTK8QaUM1o9v/u9GB+6lcijmQA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130745; x=1796735545;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFj7iFgLgK8CU3FL3KyUWwJV+ezD4EmS1gZ8IxRYRs0=;
        b=ED1uXFFuqoYpBjqaZ8s9KHhepXirh95Q/iVJ4txYji5djtUPNucD5lZbEZL6vEAh/e
         RATM/IZ+Ejpr0qxQzwRV4rbqItUWX6q8TbgglqLzF393JdNEC+uNRCZZMVaPEeYnjX5J
         zAEQMIKSomzjDE2lApqAdllqw5HyVCKzPfhsD7UD2p9rsd+KMygh1VWUhrrcXuHlxugU
         bmRXOUxefCGwePAsg5b6GNH/6t7xrza8U0nE4qOvOKSGs6HzzZzQU0Jzp3cGz1IWJIlZ
         FEaXEYKwNDrSmnEwfRo3qbFlSTJKTfwex6+/F5D+iJ7PfUW2Cpi1AUDYeBC1DfOwyKu0
         MnyQ==
X-Forwarded-Encrypted: i=1; AL+hErHaRUU9iMUvnmi5zGeQnYwmnbIox7WlrHDkAzcNO+yJKuEdReUJDhsJB0ZFMhe4Lx+KkyerjSk66ukIHrbu@vger.kernel.org
X-Gm-Message-State: APuU4Z919ZaBlb+5vrz9r+aXgFBS/pR3cWxk0vev+m+4+hffRvhP5Gyk
	TBwCDyq16zsbbpxK+omG0zqHgDCmvXX70r0YP8gEPT18vJjhBIIqH0ccu1ufsvDJM7r0JgXlM+V
	Z9aRT6viWaTVl/ity2qPL1R6I1btW3WnGWTIM6EmxbmnEeIR+WFYNNBejGnti
X-Gm-Gg: AZFdTZfzYZ6xkB7ZiEqsjoJdULVcKnsHCWlpKRWK+o2q5yhWXIvco6/G6+1TU7vk47o
	w+czD2wGui5s3nxvIHqHhHsAvHJPTRo9stZl+Cq8U2tyP1i7Qb3JNvhuBzmDeCDSW8jU9k5W3bG
	L0hvz6rHyhF78KdwGGycMK+erRO4KlZ/zY5Q1JYYKHIJJqDrWXf74WcWvcJny4lzZpb4W8lKibg
	Um/v6uEjC1d40ItSyOEGVoA7IoMvAGtGkgOemegRXmzkxOUkVWKHkViuXno+WyArsArRCetGLEy
	5KCgvCG9JJzrHsowuCH37Cv3qq/TGr8OGeTpDSTiXj5vwRRgjG3LtHhhWsnRb4P+7XiacB5+53V
	JgbYkD7Gyi01/toXeEYVCc/KlCcDL91g7UQVIrjTq4uU4P4X+4rDJJts10ucWk+ekmxJO/4Lh0A
	2k6DbrqaVXpK4yiNGAs7dYYEGLu74MjqaJ0fbLc3O2z2O9LNfU71YfZBtp7s6l95MoDeNIF4+Nw
	gS1a5y1U//bKdgod3GMjlJWiqWh1xEgnWH5+/qubCLjeOKFDkWd3wibs4tIUFDoDbLQp8jGz5ZJ
	dzecJnL7w7llsJpK3b55f+SRLDfnwgW6BEp0wUXFAsuFWYpuaWb431r1cZrmaQ==
X-Received: by 2002:adf:e014:0:10b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4abb400bb42mr53075997f8f.17.1796130745367;
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:25 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu@arduino.cc>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH 2/6] ASoC: codecs: pm4125: add compander channels to the RX channel table
Date: Tue,  1 Dec 2026 14:12:05 +0100
Message-ID: <20261201131212.161224-3-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Riccardo Mereu <r.mereu@arduino.cc>

The HPHL_COMP and HPHR_COMP switches pass PM4125_COMP_L and
PM4125_COMP_R as channel index to pm4125_connect_port(), but
pm4125_sdw_rx_ch_info[] only has entries for PM4125_HPH_L and
PM4125_HPH_R. The lookup reads past the end of the table and the port
number it returns is used, minus one, to index sdw_priv->port_config[].
That writes outside the array, onto the fields around it, including
the sruntime pointer just before it.

On the Arduino UNO Q this crashes in two ways: when alsactl restores
the compander switches at boot,

  Unable to handle kernel write to read-only memory at virtual address ffff0000c7e3a0e0
  pc : pm4125_connect_port.isra.0+0x2c/0x78 [snd_soc_pm4125]
  lr : pm4125_set_compander+0x84/0xa0 [snd_soc_pm4125]

and on the next hw_free after a compander switch changed the stream
pointer:

  Unable to handle kernel paging request at virtual address ffffffffffffffe0
  pc : sdw_slave_port_free+0x48/0x110 [soundwire_bus]
  lr : sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
  Call trace:
   sdw_slave_port_free+0x48/0x110 [soundwire_bus] (P)
   sdw_stream_remove_slave+0x3c/0x74 [soundwire_bus]
   pm4125_codec_free+0x2c/0x40 [snd_soc_pm4125]
   snd_soc_dai_hw_free+0x54/0x68 [snd_soc_core]

The driver already defines PM4125_COMP_PORT. Add the two compander
channels on it to the RX table, as wcd937x does.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 sound/soc/codecs/pm4125-sdw.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/pm4125-sdw.c b/sound/soc/codecs/pm4125-sdw.c
index c279bf0a88b1..06d51b185e6a 100644
--- a/sound/soc/codecs/pm4125-sdw.c
+++ b/sound/soc/codecs/pm4125-sdw.c
@@ -23,6 +23,8 @@
 static struct wcd_sdw_ch_info pm4125_sdw_rx_ch_info[] = {
 	WCD_SDW_CH(PM4125_HPH_L, PM4125_HPH_PORT, BIT(0)),
 	WCD_SDW_CH(PM4125_HPH_R, PM4125_HPH_PORT, BIT(1)),
+	WCD_SDW_CH(PM4125_COMP_L, PM4125_COMP_PORT, BIT(0)),
+	WCD_SDW_CH(PM4125_COMP_R, PM4125_COMP_PORT, BIT(1)),
 };
 
 static struct wcd_sdw_ch_info pm4125_sdw_tx_ch_info[] = {
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
