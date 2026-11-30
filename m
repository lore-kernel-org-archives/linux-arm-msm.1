Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073797;
	b=TgXAj6HHlbNiMeaUxVQZLQ/x2kiwwLPjBBvqwqgAKU8Ki7zFhwr9t549e1RVI1/Q9rSa
	 /HbLukA0+zdLS8ar8fMI39iejZ1oFJ2DXCmmUpYI53xsXo66WkkEdyReaM+sLV5HfjoR/
	 QJ2iBpT6g/bNWeWgYT5H0PBCpeyKsPCCVxcJLOxQeiz8U7YSKy7f7ampcNNag/fhxqPTD
	 ya1sztQoK6KlvDrOO+Vy0+KnyiI4qW/TgCWQw96OHYMDWmAlDfDZ6nccMgYUxr2B3w3m3
	 fQ/pgiG1Z1Tysheh5+20fgGSLy/cRvoOibTQKh+ZlMt0nrd5lMqg5NMfBjDUmgnYr5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=xqh1G2ABsdsLd52k5WGFejhW2Q4q70jnGAeH48f3UpP/duHZco8wI8dRYBjubMtJL9sY
	 gN4GJXb6yjolhjIv79wLlLooKjkudo+xp5k+gHodJsjITRpiKD5clPWqYaP5Kq67VK6K5
	 XVKl7YjYu9TVaTfYRovOIN8kkTDX401dKrURHPcf59rY4mkQTxzlfC7x8+fSlOvP1bhdE
	 GpXyGitKTdr2AHVYDYzZdq3YBULYXS2KWvW7Jjhi5msI5a7LGt2aB59LHPvVDCj717JYr
	 jPX2qy1dUEYd15mPLLss9cndFt7irGd0X/pV78FYjiJ3ksEKySlx43MS8gPDFhSalww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="eGTWGaU/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oiux41BT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3394606A698
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3394606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGTWGaU/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oiux41BT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQN293186543
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=eGTWGaU/d3Jn2uVUXu71YxLwI5E
	WuoAa5w9eLnK0YcCVJVyu4kamJKBb5MOGO0cq2cVgOeGLlDRptPU34HPVCPXD5KK
	JoluqFFsxWrVG71qCVCp7VJRvKApgrqz8Jmql0KMl8CVzQTkCFh/EBoQk6Htw834
	0YhVKxx8gjQvWhgWM0NvyDI02tBQ++Hx1omqUNmjQ7saGaXI64NfG+0LETZioeIF
	C8G6TwgNmuvMx3hqAeE75sMR2/XtPshL5hxrd71REUU7vcx9KhMSQa96gHM97tqV
	YPa7nuZXaWXcWwa2GLEiNp2r7M+WcihYzjXTqICffqqZN/kq2nZz1KASTLA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:23:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so271614985a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073795; x=1796678595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=Oiux41BTNGIfB6Bxmb0//VNS8xr5Uw5u2nXIrlOg/rkueGRwCkooEfkigG2JU8invi
         +HOXSmee6k5LgAaykpf9T+rx7uQUg8vNPQ+zWFa46D00zB8mm/E4wVpnrTyGb0lo/ZZr
         yCIzXf28r5Wb/jiHMulacnk2gxnzOXZHBvTweXmO0AWa1PdECIIX5QwzsapwUFKWM6Ec
         /vYscKh4q3T3Q/B6OGEjBPL8AI89RDmL3xg/O0wMHFV6xopJ+QS6Aqhy6hnr5Vu/Rdwg
         adg2DwiT28uNujD7IL1+IwRXuHaN3srLcVPTIvMzz/sfvE9AOTGgyGwtvL70JIDsN6T7
         iQXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073795; x=1796678595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=Zhc/ealmDek4E3StuTUKa3HmzkNNQt8HdbQMUqF9ZrtHfaS80+OXNE24FbR14ARnu1
         wOe4YiA2BAgaqpkAyNHZt5m8pdVRfaWWnputDdVXAltNtqzpz1ylc8xrALb8nNuy7CDd
         BbbwwTg4hFJzmn7uyfgw2GBJ9dQvS2N9QHblQxV1b2LvYT7uDy0+q880uiqRMrhc6AjF
         yFtSjweJOYWoANA1ADIbfmzsNxfrpG99pKUjD5VG692LyMxdX7AdC+E9U5jx0G3l5p2W
         HBVZ+c/Rxd2TOaw9bDpTuzWfSLMjtIPA5TjuWP+DclukKWxjGsSTKyZ5aQl23nqBzldY
         ppJA==
X-Forwarded-Encrypted: i=1; AL+hErG+OiUpFoB1KdC+2eyyrS/8xegrXU0+JLr92QTVZGViIoM8oTa3jcIZ6kLvJ5K4JlTJLeuIWBpY8I/Ur7IU@vger.kernel.org
X-Gm-Message-State: APuU4Z8lpfQhVhPiZiwS2rvIzyQSKh3n2w0EuwkhfbekJqOpr9q2QaVi
	u9u4/C1v3uEL0wfrB9Capa6GtwJM/0Z/EgH+rJmM/69QKZO9WrQ7RCNNfAMdKJ93lweqsfq+Heq
	pwR9tQrYk02GQpqUklQLYKb+ZsDq+hFaFu2wyrGG9KPeZTdosm08t+NvnesZR2LT4xRxY
X-Gm-Gg: AZFdTZd1ICqizJLAEm62r+LBWcfBHW6y9gHqQobbHgkdbXsUHXOwFR6uVr59CgfUxw5
	PSdtqGVo+lnI/3jLW5YcZ5kmwUvz3xxlNsQgN7mlGrNsORH+a2romEOz5hdikWcTLUUw8c1Sm36
	NlhPbU1462pjRfg23HcOxLI9dtsJupDLrRQGCFdQH9SUmbofyWJyed7seY2a0cS7dpdV92b+Gq+
	9Z1X8rjMfnXOClPX29trnbB4GgE4/7bENOK8zKtI9rG+qwWsGO/QxnALtkJeTkH7tOBxIoTn96J
	HasiBItVKGxuSj222dixNwvfL46K//Ve3BuKJC58i06Bc9iqBLcnmpa2CDKSmfmhlAa9j06R9XK
	+utgH5RwNC9UGZZObbM4rLaOF6u3KPq02iyZG+aItb8Vm36xlks9jm+lz+Ki0otUI
X-Received: by 2002:a05:620a:454f:b0:949:b9db:f736 with SMTP id af79cd13be357-949ba9c69e0mr6200936885a.25.1796073795051;
        Mon, 30 Nov 2026 13:23:15 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:949:b9db:f736 with SMTP id af79cd13be357-949ba9c69e0mr6200931785a.25.1796073794537;
        Mon, 30 Nov 2026 13:23:14 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:13 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Mon, 30 Nov 2026 21:22:37 +0000
Message-ID: <20261130212258.7376-4-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+drV6aPcJGAv
 nrRN4CNXBW5vVCu0QlVRZb5Mj80oEpv6QBH/WtpbVgFqhA70xblsncrL80DqzL2XCBz/eoeBCNv
 btVlkM9bpuZKx43hl9ggBfPWHWMExg4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de944 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 3V598nzh-3IRAhQcZ_It3wB-ys26K5ey
X-Proofpoint-GUID: 3V598nzh-3IRAhQcZ_It3wB-ys26K5ey
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyRZLO1Bb9Mt6
 UZPtwyLAjPm1kv4zvgrz58lfEGMccSnn543akFc+a81DC81/TNsf57ACYks2uzNQEu8SWu4535b
 QMSxh2KZE/sntLQosQ8qbYM+4+FTeyUw3/4tsmB+NV9U9w/FlbOzBMBZAmsHFJ4zPAfmOmRt3cg
 9dN0I3XbW4UbpbVpZ95QreYgdNSzXq1askivlNSNUFPTsqFFWcRqff3tUo/1Q/OAJhsHATrNC9O
 Ykwtp1T6PV0MD56MaxpSFgaPlkQG0XaRZvu3SqjXjG9X0aNpxNGqmiQepMdFt3UvMfYHX7lJqxI
 0EciPDtr98gPSZfWdQUYEGjBXpUVFA/LZ3f1/wJlmddTUFAHu2G+thCA7EyGjc22PM3Di4LxoQ3
 P3WC5ZjPkDBz/AbnJ17KlF6OTNj8eehd+AwD/ZQ79tGJEnR514tg6cIVogzcTjQX/daLZbGvPdM
 gy/AVsNUXWKAtZWwaqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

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

