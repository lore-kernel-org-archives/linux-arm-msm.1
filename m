Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129293;
	b=HXcJFviBYKV6WtXLFwGxz8mK37osiy2cpnYuapG+AsClyMjE7gsn7ZUP0i+tf4KNKtzp
	 c6h5wl5w6f6CTByICs9BT1FBNejVGXQDfCpQVdxCcl33yCn75EgZOohbvl61i9SH5fPLA
	 XB1df8F2fKaQWIWFBK/7nnR6ykCY+so7AAcqCBsHw5McwVyc8Gqj7nz5+520mtov28V5k
	 3lkZPiGWMKc4I1Rurxcmm7wo/VY/GMizwTLPG21IfowJRceqbjVpncsg2GMW1bUiB//VW
	 qGKlhKeHh9EpG8cIQSoZlWdxOaqKHEIFh9OW3XQQRnNjGVXbh1vqNuty6MN8SLCqRpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=t/bkMW+H4sF1Cj3cClgI4jag6Ogu7LUGI+0i9AujcNTMbIIydfeiDHaGemEUjFiB811B
	 mOtNr8qjjvE8LuDrv+Ud8GeuxsiHXfL4gc7QLkuAF8WV0SfiZFICZhreiVmtDUeZdaRys
	 Mw+VwURXCKstv70nRs9LMI+9AVocSov7pTiqsbSxipN93mb7sXU0W5E1SSHUzEtbdMOPo
	 //GI4eTZAw/ese9TlI55nMAfEmfTwMF/rbwJXhjO6v4JHa210Ine74JPajUvb8yAgxhL3
	 7wQIx9R0Y+63nYnbd7vbMJPoitWu6+o/t5UPe6tP+RnKRrAGMI3VB8zwaRTkNPBjjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZ1/pRQJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D185606A69D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D185606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQFbg3857103
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=VZ1/pRQJjyApxuir+vzsaAoVRBh
	dTqgUDEL855WeWwUjkT1UjP5ANWFOO0odHD+wE+u7rCJiqKBqgUBLa/Lwima7Itr
	JYryY/LSDdTh6PWF14uyTywOg/IL6doJRqE1zyGIVX53LdKEsRxpKA6wtFKxt+5i
	nzuXl/FN3+gx2hTcn3OnvudL2Ry23/M+ixC1sO6fr9ShSWTfeM380l0MTfQE3XK+
	2cqUPNdRppRy6sVzSItxoNSZbMbT9Ay8F3CqA0gsUdMzW88t5GHMADKtcbpKrC9D
	VHqVJbleSOHWMqTIaOFeoXhJbj53845jBBeGSOoFBzLOEkKHiS/q9Zm2ASw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so1602803985a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129291; x=1796734091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=hLsPiF3py3wL9cqoiP1H+SRL81IHpYA0Qr42nh9B2eMRA/Dcg2PlaVA6lQ55AO1w7G
         tc/GyCjGyv72QYFTfeAYmsVHIoKTwxwrmQWapnmPJDXJueZ93GI4rWzGJggveTA9jLOL
         Qls5YbzqdeUvZY8O6wgz0mFsgeLbB+tNqFGVs2PcKWOg7sCfvumnh2yu9Y0Enf0WCzmU
         8XgS+vGmx7GuLt4C1VW5zTfu/Jujv2PrVWjnOQDgo9NRdLFGISjDt+mpusuWq/A0/HO2
         aNpWF55s4nXgtWW3y1g7aokLM8pgg7FmAOBweVo1ScIfJB9MzFIB9QnJ7cqYfkle0xaN
         BfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129291; x=1796734091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=smbysvl1/8nktH3kP59/x2aXX1wU/4Bg9TC4/ICMVKFxVhX5iDAyuoJssl2nP5Z4oq
         DNDn9/iUSzzeo2eQf7aFZDaiMbyeVKsY7zbBJ4XiUirmbYQxWdhOC5HcWxa676OGq11a
         ZGSi+g7l+Ga+D2C5t8YVLyXoMIqHktoEp99XbFnhsZWjfpIIlGbcZI0orRX1MauczjVT
         QKG3qe+rS5tMy4VEirVcLaRpRV5D3nkBLA1HCTk3FeaMjAtzAt1XmViMLanevoO5f5oT
         MZs+EiaLq6jW1rQDaJmuq1EqDn1pzAVWoPmkjbXLvbeXfF0AEZ0aKaFD2ixsSVJsDR02
         Jewg==
X-Forwarded-Encrypted: i=1; AL+hErFIvEIrT4hkVM969x+7EAnUj1Umqc4iOzEPD5tC1JJEpBuI2CxLMUZbhHNNP0dHj6qnLLHM9bA2yK+mO3UP@vger.kernel.org
X-Gm-Message-State: APuU4Z93USnakj+5295fLI3d8NYhOnMKxt4I0BH1vtUKPP/wX01z/jK3
	l8W+vfH1LEZOUimrv+yXQ2kN22GKdWvDmZMqAtjnRC2BKHUO6/3RnYCoDEokFbhJnrN4+MdsRhW
	Ur+NMsQsARlbR/Nko0N9+Vqm43ReCMOoC2KHWzZEDwFuSHGLtKPTv6IgNN+mUIMa2Gv4v
X-Gm-Gg: AZFdTZe+DRdP1FpCHqHjWS71BZZSk7dU1QPOzeD2kbGFurWz8uBICHmkRXurn7Nf2b5
	3fvC9EHO7Nip9OyjrRzYrxNVG/4p6kzmUjw07fS5C/vckEOAgGDVK271jup/s3ifZ2H63SASfg4
	qPcC4cPKzbtd3TESOmFFzOQ8MSW4VpYszmvIC249+IJ12yR3P2Qvk+g7U5F8yCG9pdShv6zLPQ2
	+YykvCVGACbFqgnaktIaEzVreF1l1qf2fZ7AGJtBsaeqVDVlKLB1vPsY3LvqrSdpmUzB7sJiEwI
	dr+x2emIUk2LHNSLdVTlbeKkHyBVbEcRB7cFp693vSbsSHarkFSu4H5wcY5OConzyyE9B/U8LBp
	XZQ1dYdeFXN4CUj124lepYiKTEtup72Wr1z3bLaEjyCfICtZfQpxNI2bUn3+Ek6y2
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578146885a.76.1796129290633;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578141385a.76.1796129290153;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:09 -0800 (PST)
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
Subject: [PATCH v4 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Tue,  1 Dec 2026 12:47:32 +0000
Message-ID: <20261201124753.196748-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: quRb2Oke62tnoe8h5v2zd4nrknqRuQdE
X-Proofpoint-GUID: quRb2Oke62tnoe8h5v2zd4nrknqRuQdE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4j98NcxGmbzh
 AvXqolbeRiAyIoRIXXgMu5QwvsFTV3rKKKpCgmNFBITq7o3G1WUwUV05e6TAdJ8EMEAL7YfKW+5
 GG3exv3lrUYetN5q3SEeWKy5M83xL6dctB5N313n0kFB+oikwjaoG3ClJ9vlM3fAH94JtTcDe3A
 R0BxIiQFSAYDM3BSNwyxiuJylYEFTvtWr9Fy1VyAqkzOVYoIHfvCRes2BiIcUr++9Jkyy7NUuwF
 MVsVFcI6i7vxvpz4zr16itf5/sX2xWGdj+YQMYMvOsBkwe6NuvxESPdKoWLSWAsOEjfPp2l8RSI
 LAzk4/CZ9fdLzW6OiqRnQN3ifUbuwfEoheeNryiYlhXnRZGUPAYHhe9oRWNX7/jT183nT8Z6Dgk
 HDvYX2isAidql9SvnGpV5pdUdV/+q8owBhA4fFDW6zWaZjVVX4KkERTfW4vpu5P7BWsWsv8bWmK
 X0oxpUBfJeOXDhKwrgA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1bk/6/Cun+gr
 qaFh5bOIkOwgZ4XvYNbfTkwc1AtNfreJtjfURt4lrUcnTtkxiM5+UH+DILGMuZX+bX99CmQVYDH
 0MD5cDUeY+6HAQ6fQRNgXlxNxtlEYMA=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec20b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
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

