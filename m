Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129289;
	b=Mho4EXFiFfSJQlnGiyEPYNkbSybRW3kDTFBOArLKSj4csoAea2b6cpIFpQg/5hNKffvQ
	 iO6LCV5FWmVwsxYCjPRDC6jEvwnFVWfSoqZXvr/CP9kD3I9sNwWpsoYg0s8WgbRQieka5
	 LUOZGsd4rahyR4c54OdsCcKmylrC/7lNOrR0UFT7RqrW0IvTMvoela4wvRKja3kfg5AJX
	 Qsoe6llhqvUtR+dmkbi8/4IwWygCFhqabhmzCCKdZgGgBzbWxrSnQX685jCJSBtUQNHpR
	 KGsjArgHVaZo9X5TMUZ16tllkbA8pqYxiJwJh+Fe1zC1AnoGs88khkL/ElYt0LALUmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=uEk/5u2RZlUVjo5y6BclqquTkZ4iWg8mMRbXHBK0UnrWYpJsHih8bmOiCTzm0wYff8tC
	 U7qejMwBNbmWJLj4DkAwJ28gIHlZ4KmEpIUFnCQgeur7/9FLD7Gi4joiXF+9isaPu83Ez
	 qdD4nqfPWI2Ot3xqR51hHKOucKkSc0o514kNUgAl+XoeHIdC4GYnKADhnAuktF7aS9UTZ
	 t6WmC9hckC/ARP1P6Tt9gPXOd5kneCwm+gbdD254sjsR88630b+b57svGFjfyYcdmhOLw
	 ssdc2iNnlLAb63mg5X7pVUOg1/yhBaSeEVswrJ4TCTKpr4OgMKh+TI0mLUEPtsdwz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEAD606A339
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CEAD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQPul2313338
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=GOLgXQRU3jZYEFjC9cei1dkPzFy
	JMlSg4o1GU3/DsJYpjIWcrPxiIEsOEwvcpYkcwGyAADpcylbiJgb0h9Ljx7mCclG
	DV50vbEnOj8IBQUoF1L0jVf7BAD+qhJpCTsxA3YmDYQV+Ij3fsTIF+2EQrpCJcKt
	63lKeChGdW4OnF6mXOqGer+hFH7RqTrUZY2NaBkvSuqD71aEnJpXGid15CawAMBJ
	aH1D9Yxhqjf8Eif2xOYHmZYON2Jpx4vmtbnFsY6DkvTSUFOI0nX6Nm+5+aQmjdv+
	0St8qr1gR2p8mGHFttA88Ej4AwO10/+kBbXrwvA7h1gOz4HyuNBJfGWChjQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62c3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495dd0f07eso2004338685a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129288; x=1796734088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=OF56KjWtpYabHCzHUM6ewc/0RLtABlVvohGSXyRmImUFX5MsHXx0JII9e9hWKffjkX
         8yLUzLW39U3fYocuBoyALhwtmRxbFbKVJzNjtKr9DZrfqQUIP4LYv4Zc0mwX9oH1h5/O
         aL/mtTIoFd2D8yZW46Qcgj3q9amAnO+C6bFfdxySy3gfOLvOFtxL9iQJ9oUSV8HWIxKz
         H4SrD1oAn5QibUh9WUAiEZ+A7ANcoZnFkGlEov0WIV/a8YAdc9jWphIPW3ABz4I04++R
         rzPCWn+xUOyAqHs5hmTYOSsEzy10fZLVdRRR3ts/xzSi5xvR2UMO0eYwKYGqHfCeeSN4
         IkZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129288; x=1796734088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=Biccf/ikxZGixbj1/4rhbYYy3stOkJJjMXzVhLcbwL0sKhsQsOaY2CmABZnEpFv5Od
         HbEewj8JPbmCfE/c6Xi//zJUGB3/Ng2Iu9rNlxOiBeN+q6OhNoU2MeWqPajnQmNc65mw
         hoI5AVavRhcgmkOFiBSlhJFc2DbfpO9P/w4o1RwODHmKfxhvY1b+Xl4L+cj0RmIMfh5x
         gV8V5FwID//xM5TgA0oD/14SI9FzNDs+TBlOrW6N/AHbLRRH+aAyMbjyoUDl9iMHaMZi
         ea5qsA6Ki2uukOJ/5ner+fgR+PUuQaNQjlsGvw09nFErF811hDFtlU7rmeHN4hjJr4ol
         Wb6A==
X-Forwarded-Encrypted: i=1; AL+hErHx4E17scjokgjNqsE6rlCJjqoyNH+dJ1ytrvZOhgefzhouzlgBkswogkQAFkpz8VmVcQfO4pbxVHoroxXS@vger.kernel.org
X-Gm-Message-State: APuU4Z+nWzCKT6r7QjbjcXhfpDo1OGb6fHkGAnJPwJGigG/81cUpBnYI
	LImWItLiIhuaVvu8T6dte+SN7RkjxX/o5+A6twPztITkecRlTTUsc3q+9uls4eApTFUvUzmU9Nc
	FGwaS2jYdpX7Uxt35xHiKHpE5g+qNiRT9+kDrUkDa3Y27mZxHPrkD+zeWM9vqaXJv1wbB
X-Gm-Gg: AZFdTZd+Azqo7AvetDyUw1E0iLqQGaAr25FFihk7qgbBYYMTZipd4X7HOi7lsX/7Eve
	MJSs+X2N7PqPsv6gIHRTWuw0bxjhO9pADMF7JeT23hgTnZGjxApv7iQxVA/cmmsaOZ2pBZNyu2s
	PBUjnLvVRwnAL7Xq8MZyu7RVbLn8k1ywH62epXbPevzxLCAZv0a/hTyPfOXKlD/fo/7G7syUh+l
	eyRTivs0Db09fbDiFoh9Db+BxI4QAuoD6JJhTl5k6WiHkrpB3iIeEe+Ift28lJAKJWs1NYckeAB
	qvsEqgQYMy1O2TrReEpwdDv9vwOqn15mX9eqN0LKKRMNrd73MiBmrVE1pOkDExP9vSkxdwLAcf9
	4FeZ+2FS3umqTjbKf/8No55HKUdX8uND+Kh/7f9htLh1A2r6L5abyPVyGNGbWxoZZ
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737494185a.28.1796129287700;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737489485a.28.1796129287214;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:06 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Tue,  1 Dec 2026 12:47:30 +0000
Message-ID: <20261201124753.196748-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzL0crpbhMl23
 KYgoL4x3FnQ7O9qDSivgfYaWwLZDL4r+ck8HThPek9iGnqBtZAZlTld1AIYgNPx8kpxnhj37p7j
 GVMRvqdBvH9x+FxK7C3jEH1R6IHgBis=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/gIBgEwe2+Ch
 0Srq6DPPH5xzBJzt3YX//CrosMxoxzdolO/7VFxQWTO6oZ++6jU8D7+j4K1WY+nZq4wq3ST+dFy
 mpLmVZnXSgofPsr7DEJ28nfclJ9uPERucGlAYSmaqqKbO5WOftDT18Uc4XvlHihbviwERSs/fqL
 k9td+lAefa84yJI7yVrLdHmZ0PoeSbR9DkmMZxHTstntBfqsv9d0Bb2yur4LJx+6v1Ic1BaMpWi
 PywgRUIRnsLnHaOAaveQyR4kzr2FFNJV1/L6ckhrv8tQzIV4NgQFW7tBF7exmIWI65kz2qyghOw
 Hd5UlemdLSfptSNChpPp4sBLywTOmztTYqwKCWKGQ/sDqfUYIyDWp/U6m/OwuhZ1sd6UsgPeiXe
 XuejUAEgNx1ESQ2autib57zp1xS+bn2kLSdveYheyJlMIAuXqEm7qC5fgX5zxNxpLGwp96/wW29
 O4aL5EbhnOMT5Ez8GKQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec208 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: J2b3a0Vb7i6rr9SWbbMc4IyirXo4qDqi
X-Proofpoint-GUID: J2b3a0Vb7i6rr9SWbbMc4IyirXo4qDqi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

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
index 894a81b2d983..29b1e7254f90 100644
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

