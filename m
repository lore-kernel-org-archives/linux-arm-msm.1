Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408230;
	b=phTF6BFimCVTkEZOvqgiHlDRd1JCgRLrvxEKbIP0CzsUu1NTqA7I58Iz/MYwGKT2Svzm
	 cjc38xwxuWlofRiWj5tjBd12Ejoy/5YGRxS/khAZtFe9ROmtOF5phQXUqybaCWrwkV2IG
	 DOZRxaO1eVJttxwKZ7Y3kgxK5d7zPpSoK/0J1Yg0h0MoBH70aULnaa3Y7uk6Euu/lRS5P
	 KHirVyjD92wMRZK4kN7W3KdBVn6mwq9o4eQHqCMRE7ZfvpJLmFb/ICcZpc96s7V5YD8b2
	 lscEzT17+ilpibsPiGdb34PemD5AQIwOajF7EEj+mHQhFhbQLQwYRkDHDPwb+dn4KRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
	b=wnOdSudQ0pMk0gRpCFxTQPtgecnJkseilKeNhWozQk30t1aJBsjShr4eEGQkKqTT4A37
	 aE8zKn/ko4axJfl25HOPuAC4x8y+1yXXC/BBmZhp+CIWH0ga5X5mz5fblIaKl0pnx0WqN
	 +nGYJol0svs1iBXWW1+rsUE8B1vltzhHdq9wGI4KBO2m1jA6xyoFu/JxeMIcyRaA1/TW9
	 kW3BvtHOhiuMxzUtZUFhyPUJEZ4B5DKj9uYLAtKO4wjYAD+aZR0EaNsOIX1Ttht1zXw2D
	 FtC1dje4mcQ58gUUwcvW0FAnfDA8at9K1GKgzYInde/NUGwPL4YbniBRW5y3SN32mmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aya6uq9L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47E9606A687
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47E9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZnoenB0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aya6uq9L
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7oP2j2027392
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=UnvI5gRP6W5
	+mOM3togEdPtEBHaybySo2wCE5nU7Xco=; b=FZnoenB0SCTdDiQDNoSBQN1PA75
	OCDku3qCEjNvo6JF8L3YL4Cf+zF3RSOZePIomCUqR1lHmwtaegh/wwTvUS8DM7E4
	hov2THMhvRqxjwTfKQ4KhOmEqnCN6wYWejCtkTFgCW4AIm3blRLgI7Eg0SfxZ3aK
	ELxX3kEfbT9qlIIWxHkNaAVILtnLntRuJeXkGX/3SLdhheFrm3D2oCFpW5Gihybb
	s/X/oW+kmtB0YLKjCvEyZkARBvpT0riXJli1A2xZh5pdP1NpkpAljvECP/2dUhwQ
	JTj1Xh2xdWbV4cCClr8wOfZHtlzFJyWjN31pxmLjI6EU1dUB9J7axJJ/3Cw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4bb3r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:03:49 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7b206156cc6so1134929137.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408228; x=1798013028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=aya6uq9L9KXyApheskC/0A02rp3BFh7jQ6wIs0RIPFM5tBdg6TwuW7n2yMG8sxS0az
         +FSHh6ojyVx8ghNuT8+r+VKUcgnUGkCBilY1yaZNAHZmbm+Mm7bgQ+IuvH+nsggCJNhY
         e0Ib/tg045Y10cp6ZAVgdKeNHg/L7kkvmdITny8UNxKm3j0DGo1pmvrlBJxnC7iv6ler
         SYRX+QDXHqbVEMT5TGRW7qkgGrp2HdHfMEhLI/aE4W9WaBSHT/9WXRndksnYxRut1Qng
         FEg4iO/wQ76EBmYEFyNzgJ1sdcd45dSUL6zzijO+sJAGYgywi1eQOMfAqzbjAWEBVVdO
         VHqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408228; x=1798013028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UnvI5gRP6W5+mOM3togEdPtEBHaybySo2wCE5nU7Xco=;
        b=xywzj42TaB6vCrlXKPVqcUK4WnRJYO9SsY2B3vNNrntPwvDE8vEPbNFsmFR50M7Saq
         oYIQw3hdANZBPQ66iqw2dlGe0NIwWKypd/crHyuCukkubfXRZRViqFw/+ag4g9g1TZb6
         kwfG9UdXg57l6wWtrL3A7VBKfjnypLnJOXgJNBB9AS7iDbWbbAjJoMfAcnniLhzac+5A
         SDJiJxPBiG5i6ywIrgoSvmAWty9O99cc2NWb6ZXKbLVjk13XHvpZTfb8+lYwMqXH2OnK
         xaTZbQ23YwVvsgxtftbv6A73Cb+KPlt98X6oguo/daSzwJo0wFtQMxLlKnD97AiYLpUg
         d9Ig==
X-Forwarded-Encrypted: i=1; AL+hErHEuikIXUv3ddIBZ3aeeZuTWwboDsJDU6HtbAw8fMCL+gU1QW0b+yV+bxtG03XDc9pZ2+SaXU93Ar4K4VbQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHO9i5PH/mM4pvvQWl51Zpe2ViMxh7DclByAMeSx9vqQ766F5st
	KmDzC72aohh11wzaTev2F0En42meXXDCp5PpMII30n230SC48wNjVcy2MX8jyQKZ+JLOU+8d6ek
	bjJRJY2zi9cUOTQ/g1fK2irVOjysKK2YjVENlCVXxRDqw8TDDfcdn20wcrOagOfQ2GH7k
X-Gm-Gg: AZFdTZfogiNLM0VK8f7cls1s5I/vv9LNi6khgASOSIZRNW3/IBBwV6slKDwfkaGweMM
	woGcA3CzEcUPXRPPVykhRDTr89W7dwKL4ihNwC1eobDq7xKmaoyb3M+aEkfYCJb82DBts9IFDgR
	R8xZGYuSHE1HuKOWNxtaC72ezkdBqV1JKwRhfu+sAGcoX77G6WPdnX1fgGc7Lhcmb/15c8keF0r
	wlGq2A/eDDUXVXd1L+GtaQBudxK4i8HmCHdfjKaz6NiNpC91skqVdTyGnyb8ksJ6thuIv8/NnCF
	qtZrIXnx03xmdAOXcpvidWoRIye1D7e9IhYxROHUjQq89xGycQq6YBHJDMMmY+40KH7g3v3Njj6
	V2vjQPNI4zcFjNJtAhvAoxqml54g0DnOanuzCcXjP0FD+KH1vWZWstKskcs0UrvLkQ00+MW5JbS
	A=
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050075137.11.1797408228158;
        Wed, 16 Dec 2026 00:03:48 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7d0:57e3:d480 with SMTP id ada2fe7eead31-7dbd019e9fcmr1050055137.11.1797408227749;
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:47 -0800 (PST)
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
Subject: [PATCH v6 03/25] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Wed, 16 Dec 2026 08:03:01 +0000
Message-ID: <20261216080323.19893-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8M2XMmv4qezu
 ouTG1FzKcI3mIvf/tddn2J2qHVkQ68uWp0btT230zjP3HfTjMhbR0L4760vFu6CwFpbvHRCiQse
 QHWcJwzuxORAZ8jnsxrzyJVn5UZyP7c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4lJt7ObLruaf
 T8bSOYpBWNvCuVnnc5FLkXkz+fK6Kbn9CYqCZsrX2bY0WDMJC9yIG9Q2Q3nyva9eHmLsC1aoDSD
 cAaRord9xWQ3uAcyzkeoQ9t5J5hZAKaznj2y1vp+R/iTCRI10m0T+fSIqFbjMtn/vTj3UcgFAW2
 w+6T+Pb3SV6k5cBawPak2h5kSH4bcHPhOF2ne8Ihg5SrmApd5dsxWdd66HAjnqZOQtLaTiQiFf7
 H0RiI5VEHtTFP9U0PsTFUyUbF8u+wOCGi64VevOiI/82UWqYzTsrdTeiT5tBq1UHhmoT3haaSmx
 CdvnlHUZyFAJD1zztn+z4vuR2HGtp2OxIrN3Kt5BqMO4r6pIpjohcLe6I1TGsCI904B4+uWtSwB
 3OAz9vxip76ZjH3+ccdgTrX/VX43LZTUFR818iAyqUa8mbP2Az9lC4ADLmU+ONAfA1nK8RiGk+i
 N19lb6J/puI0zstQdRQ==
X-Proofpoint-ORIG-GUID: _3mqlUefNUt8ipkz3RxK2ARMN37M922u
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2245e5 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: _3mqlUefNUt8ipkz3RxK2ARMN37M922u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 6db677df91b6..9c61efbf1840 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

