Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408227;
	b=c2vOUTxkha9FFi2NHdAilkBAoot8aYQvJzgVKcIP/VUgpGh1t/0nJzM4QbQQRcMd1BjY
	 8b8iaATZ82Ufh7qVRm4UEpe77qnCVH+wd/r2WYWyexXFi+6mzE1lB0dmOi64gg15jXzh6
	 Tvh7DM0jW6BqjuMjSAFl13NwEWEXyoaUbmZipZSEpaP7zKw+jzpU7g+LVeRvNeRiTtGX5
	 LCBmTg5IgNFfOWSIgwzFbqWCmD6E5iMbDCbT7+evx5T7s/dSRChQzDXo2lxh9GL4vV3+h
	 2TZhmJ+YK/4gEg06mFIr4uKrgvKt8CnobGa26FUfoioNlbBC8uI4+mA+sxaSwYK69cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408227;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
	b=Stqkx2qhWzaNoAS78NxD1891vVc4cylSD+e72viZ4/AchekLeZSgZ/wJzdAeBjxphybF
	 Z2u4vG6O8fJWIVw4NJc57AYYoe/T9XTkIU7eb14GgtvG+LU9wdUSGTr7BnXQ67bfFFfGN
	 44S+THfH9GX7H/9JSH+ECoOgWQmzCrzUJAq0x3aHqJnCrfQpSsZZK5jN7GKoPkKmaDHYV
	 X7NL7gViW7b+v4zX3hnxfxdchxP0oahFICI5HYZvZHTtgEmXfQoqCnZqqjR5TcM6FzM7A
	 5QG07HiKYxAYxs+0bNeo9XonL0GdsqZxqjvXW7PssU4TOxE+3zNz+I9kD27aLYhP41A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBVrdXAf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2735C606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2735C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O8nmFVQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBVrdXAf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7hjNb1573636
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=cvoyFHCkQvO
	kxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=; b=O8nmFVQqQ9lcV2REZ8q1xmov+Ad
	MOu7zKs9se2D6Cx56QjuPmDYyGap/rhpIMd0btBXMdimRYLgtxSrJJFTcBqJk6T9
	yu9guIJfyx61k0Sdezt2e0+lWBj4crCJ5bsBsii5lydPrs9u5p4gRr+ncDXtB0IR
	eMDnIiXWPByz60EY+QHtSopCkGm2ugCScDnkDeHoE16OxaeOr40VSjWpsqwxWs4t
	Dfvd4ReP86pTDvadVw4o25WprHqshWRAb/FVj7T159AB3L+MbZ9jRMnALYa1flWn
	aghVBJ8U/h2paVCW1LXWG0sGVe4LhoRyyo4E5vpFfgmDP35bIVwhAwz4tNw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8up7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:45 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a187274d2eso3521241.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408225; x=1798013025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=gBVrdXAfypziYGezOafJtVe4FyUPYfnW7pQI8AoxnrTR6CdTlb8WvHIHHLfYgY/W8n
         CIovrHskaA+XwUzI8nQYBaqT6hdhurHZ2yiPsJp15SYHn3Lc47ijYUlXlnJnH8koy6HD
         BPlJD6nlMh1EYm64EzUKS7Ye0Xst79tlb60WeN0k3mePQZMfSGSrJG/jrJTnnywQD8Q7
         gjren/G8PTVKIRToOiUkh8AW7KPb5X6R8pbU+aBgR01sasbjEwfWDthnSTbzsgVrD7z/
         L3/FvdJqqaWh9mH65Bz66IxW9BKZNCog/sCCuqOxh63t3ZT/dsIYU+9JsEbaUuoOsjHI
         x+Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408225; x=1798013025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cvoyFHCkQvOkxv7Ovg6VDr6iqQHbTOYk0QIrVD7JIh4=;
        b=Et+jia7pqerI0wcTMnqHNqaFCyW9+ZyyH65tnUvgqkpigv7kgwJBagxutT9lM1hJz6
         WXl4rXGUIjh+iZNczMP/hlv+9e/kXU8+cqsu8aa2DRcvgPtmnqzEH823xRt4+9+rKoEH
         iMbUDtLYlB5B/LmZhkKto1ix7X7+VtL3UxF92NFKOMK2vmgSqhzVlYMUnJXqbJScwQSv
         o/pV9ngdy0ZKqn3soenI3frq/OJkgXisORuVhWWQLNbDX9iluWanWavrVWt7rKfDD/na
         LKYnxYgY/2e6isC9MUNhPBhpAQqc9phlnJc5BRKPp395FEsICTEQtMI2h009wIojj/y2
         C/ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHzhULgQ8WSDRTCG7xZ6x6aMf7jHKKlUraPHrgVRkcelyijjtnrLUd434fmH49DQTuvF+iDzhjhkLi8I5eb@vger.kernel.org
X-Gm-Message-State: AB4q+uEX0AqMG6fC/cz7C9wS7wMeE9ST62EgAD5nwIecM9N/ATCD0ZiG
	dqx5RWLtVeZZC1gGGrb8zfg3vpAFXIrxV8LbkpoL+8d76UL9J5VZPIpoN4saM7kFdQx4WDPdXlr
	gb3HBl+0q2hG55Ovy9KmYy2uyfXfRGYqshQgk45FuRczCbsGTzghmzhwWKNR9gqMbdamO
X-Gm-Gg: AZFdTZfHJV7ZmGC60gSjccaJNJCJZrURq8QhFm0hDMZUBhRQMrYO4vD7rG3X/ud5Leu
	0kL5dobBnFFFi8VddVz2lc8+Ekl6hCp2hHrc3kmX4gZTxGEiAvI6EjWpqnZH9QgFbzUI6eq4Exj
	YV59VJlm7nngMd/kishn7X0pb5mZQyOGIgaUCqee2HvF0jOtvA94LJwOIi7TmX9uyEqXMyF5S8+
	5/itldPPOeqae2ItmInZskYnGw/BKp+Ak+vn56+K+PrjoLmEsgbNH/nnWhoCo5AiAHZ+Jf+RkW6
	M6B9S9VbYsU1K3V2Oue+8RkW0+GcNz8syY/WkRrv//0c66PeZSX3alnlsPradEfmHlRWIix31zb
	bmET+7wRs3u1WH+eY7HKrgdtFQsk0/5KZCh5FwGAHigOQTIAFYoATmKDky80X1bnNW1W2tkOrlr
	s=
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id ada2fe7eead31-7dbd03c32f5mr989114137.29.1797408225249;
        Wed, 16 Dec 2026 00:03:45 -0800 (PST)
X-Received: by 2002:a05:6102:549f:b0:7db:29e5:a6e5 with SMTP id ada2fe7eead31-7dbd03c32f5mr989092137.29.1797408224806;
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:44 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 01/25] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Wed, 16 Dec 2026 08:02:59 +0000
Message-ID: <20261216080323.19893-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245e1 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: 2oGlUo5b8ibjrLzdHLvLxXlffTK3pNbM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX9KOayaD4KJUm
 yCs8Gb4jAFJQgrcljxfBrnH/RQHbeoOiCTVE6W1likK0VW/soYMSwsRsuIppOpi5HLDjUa6er35
 X/bMVsxwRXOESlXJiigq+K2XPeQZrOc=
X-Proofpoint-ORIG-GUID: 2oGlUo5b8ibjrLzdHLvLxXlffTK3pNbM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXwSQJXJY2vEPj
 wuVs2II4hXkNEXxxleVzJ5o6jiFQdpPxsp3mfxH6NQwjzotwiFontTIfGQYW+5De7y0c33ohEpW
 em5TpIrtQlo6DR++XReA+Z86c3DM+xuDqq2XSK9hA0mApdnApiOPIQIV6t6zMETvYnR0YP8ai7Y
 /QMiKNREADiNIwIHBh44E7F+uRwMTRc1buwZTQiCqI23+2+Oxau4wQ3DlVDwthbOf4lR3YOU/Sn
 5g0WgaPHEKAaOIQk6yFovVhBbVNZ2D60gh30QomYYHF1cUc4ERtXnuhX2Rkf09ItL+OShJCVb1l
 rlOUERqiSqsXIIT8N1XMTeoA0+UTfPKh9mAsowXaGs3l203OVagczuIA49o+pkigCQcF0yMf2J5
 SLO7iq8DHqb8a8dmQ2eoyfYYGtCY/RPHgXHL7ihXujxhsp9ML1jXhiuOH17VzENrU27DJWv9Kvh
 GioHElVZHdG4idjM+IQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index f9223f74b001..4456dad17cc0 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

