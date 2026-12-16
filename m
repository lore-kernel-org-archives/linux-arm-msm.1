Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408234;
	b=v5EicXcIsiS9oLg++gKoNXRkfo3ZECmPylWE1pzkwLmpsrT4lJ5pF2vWHtt5L4NbNDj4
	 +3A2BLC3IvsRJmWXyxG4Cb9bASwe/y/6bDNfuamn2IDloNsBIylQYUjjGAYhvO62PFznm
	 AcT4pYkWYAcxa+p+UQqIohZL/R5X4uOnOI0ijJETaD2qkXGcOQ8PfkVRt7VDtPOyJElLB
	 mU4mE/z4R/P4pCJE5dWq7SSAfPrD0Wc3uzN6MVZ7WjOQaz6UDySs7e18OCr4hn3qkhOs0
	 7KDWp+kyNQi74zgAEZODzGgo5FesGGj9DMxuezp06uOTenuCw4bmXKLAu4fk0uKJCEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
	b=RNJx+fiZCxGWOrBqP7WKhE7aVTiG0M2DBmtl6uHo8PrXOBPzuSgLE+y7SxIztvqioZky
	 g+YIAEJfqIFAa1nDO4VUayJ9gkDYa8sktP7rQB/OBLNCdwPupgsoxLF33TL6v3DS9uakM
	 +z4wBukkj/j2L6SQjcmVO6srHEh37emgn/BU6bHErqUbnuyYyWYtUYi+HiIe65YQn0+YM
	 S2ih6MuugiVjcZevxqJR93rMM06hV1w+h+G7kHddwe/ImpKlPvB0+m0OVSLnrvWh0cSyS
	 PIKzjm6FM3c7AK5uSoCx6Ye4+41Rxa6xZaXi26c+i70NeEKaAcGVWQC7/FeLb9I5KMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507F9606A6B8
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 507F9606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7mBqX977902
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mEdyDfpSnji
	Ni75pwVvixguKB8znmyWxwcul3WuSZHo=; b=lCg+iCE3mlqHTJxxtXnIUGOhrvr
	ouJloCPzP3OAF+9YqvWNJLXGerpsVlUwfW8btcskI9QBLLRgu/eVOGT33Nxo95dK
	O9t3INDW2K0Uo+MYVPpJ0uIUvaABh9VBKIQfGM7sO5J1DdkGd+pd8ymp5L/JTbaQ
	kyqJ4SdBHZK4MRzxRP8ncSTk89+IJrXNPt1jNHztD8WwbAu55C9urzVEiVIcRd80
	0K3miDoWa2Usb2XZQs1S+DlqLwb88lVpnp9641bQAAnAcr39ks/tIH4GcVuwSqD0
	3QIAPYNqaPtPhj9kPado9Ra19XCxWlxhxp2fk8cVR77OEKxvKC1/0s/K5Qw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52hpc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ca2a4489so241761137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408233; x=1798013033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=KvvgqZ5jfY9Uz/+qlNoxTVzK7mHRv3KDqPSB/x8ehn/0US3EpWdKzHibgTZlhXPPrt
         UhgJiCu8c1R4MgsnhQnH4FgDlFfwN1x9wcRQ7hFaNICTNTHtFVA81ZDSa1ZBI5xBaS7J
         VoHJBEKifQfttG6ruGWD8uebnxRQO4m3wRhnCm9fOZaUVAJIUR/bA+8mNjZNNPJJJYGW
         FSEvWegXnTvsJudJxwNmrSUtwKPJMygOiVbvxoy/9jGCo2YNRMoldprsZq0Sl+ru9rJH
         IbC66MuTDzIrjoGxMoVJ9yVdzUIHqTm0zErpr3s5H2hESy8ip4oEoy3z1W7SPkW1s3E2
         llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408233; x=1798013033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=SPAeo9Yoe9t9NB6TcH/KRAoMPGIvqUl54lNfqPCmOGqhITAWgwImvOkves32AbBYL4
         5APKX+pFbkys9WI1A97wrgMIMsFQfHjq+ym71hZOwe+ldaRoaXiwV0J5MAxOqtGA2ceP
         uPFI6c89g5uue2Xap9FVBEUcTkVZL00ARkkkbcIiicGPBAgI8DgnPMEb/2+EgWX9H3tC
         gVXybXN4b6grMb57bZWdwLaCPNNCZazwihrE8Q+EDzsKEseraGzHaOGxyIq7CgEa5FJ9
         SZNkaqsVD5dMhdk+zCC8C4wvyyG+vX7QFdrN/xY2EaGqJ4dPGfxqRN/hEYFT/5j0mxkA
         aAbg==
X-Forwarded-Encrypted: i=1; AL+hErGtLEO+CERQwHSLfn4/UtrFeg7GnOTwDtbsztrsFGLeykFGme3VtGw4sdBJupdkbqEFZAEQfHIkMFa7SdJB@vger.kernel.org
X-Gm-Message-State: AB4q+uGo2R/3AHsEhEeyP8eiSmyonGlcSsKJkiAJ8iucCTj8lweLBx4Y
	SiI5UQv6i3oPFjGqjrX+8qdwfVFEQm9I7DzXvhEq/Wt/AIBBaNfWysoabB837Xhth/NeMH7gl9t
	svg5fsRUs+laJx6bRVQ+zRlJn6+2VNqGfMdqTGT7I3xdK/lqxRln1KRL9JFk7U+jdcpa4
X-Gm-Gg: AZFdTZcTJflvdvmVXFRC0Upt92tZUGhFDSR3NKWUccgaV+6KNb9ICAFD/Hlnf6XTXHN
	1Vv8Z/OQ1AvVNZC4YLW/5lXZv8YSUOaXLyupaNGEBjSoMSCsOkI1jZCjX3A4k4vYVc/mJGAUSR+
	Y5Y5ORKGs0sjIA74+3dAfnqxk9PE61bDXl7KC5fVZlhksi50RwcWSHbiEx/uhovqh0O33DpSAne
	EI4Ez7yFy0ntGAEVeMVf0UeN+zdfSJFBsFyRKGem5N2xtQzOwTGDqmHAuLfwthHnGMLrkU4709h
	u0c8dAA4W13GIfcIrwLQ0w3MG06PIRQNhSS696g/ygcUY4CX9dqdWizFnbvs07oJig7G5yBOb4x
	qSc5nSmJYeOhssIAodtzrzG7R3WzF2LXQwGBpFxBdXcn36K4QwADwG2xnNU+UYABRVmadMI/Zfq
	0=
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440453137.21.1797408232715;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440426137.21.1797408232104;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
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
Subject: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:04 +0000
Message-ID: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-GUID: D--Tl8a3fAn3ltS3RPT9uwTgi8_jIHT-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXzbwOsgXQK3lP
 GlUnaPs8rLwcfgKTBH2Kjjh7JepdNyUFfnQyCokztj9u+I/6KSKRrji9zn+BGboqjJcZvnEY63u
 0mubyC4TbtvrhsFH1GH7uEr1I7ie/YY=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2245e9 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=OvKpkuo21zVkkKGiR0gA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX7ro99bgtbB8B
 ZTyhMQ7vAf44a8O6dmXkspbFgqDST17wqXkvkd7Ms4bLsrgoROYYBer7Mm7dGsuhlSxovEy9ni1
 G06Xn1ZDiVPC7cz6emY1qVtmBZdIXOiuQRb591K2bHg1JZWVPpDH5PMt0jkhzUZISXpx0gXODMm
 STl/fGqxuONeAcmmARzIYd4SETdFZ4e1CKKFGXUj/9/HM0IemZeFwJlUsy7kxJrdzF6b/mTFKGz
 KVaLYwn3aB6ND3AvM+6CB0D+JB+RZDuYzuP3i3vhWbyXYvIgzu4HMWH6HBV69Gc1vO6NKDn6e74
 HVP8XouX83q8uBZZwASw2jMd+1GbY9z+3/ZrYtjSmiAB76Qw3PwhR2BENFWD7gTF8b6eXe/+G+Q
 1LmYEV4U4oswamAraebwSJzc5XzNvdo4+WmcNjn55ql40wbsipK/ITSigFrGrI7uJYzy6Rv+qOo
 1DRSong5mB2POnGXFGA==
X-Proofpoint-ORIG-GUID: D--Tl8a3fAn3ltS3RPT9uwTgi8_jIHT-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Mirror the wsa8840 binding: boards that wire up the VI sense capture
DAI must address playback and capture separately, so permit
#sound-dai-cells = 1.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
index 098f1df62c8c..c60b3fc3c023 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
@@ -48,7 +48,10 @@ properties:
     const: 0
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
 required:
   - compatible
-- 
2.53.0

