Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415888;
	b=WtqLhDEXo6py/d0E6ozLT4piKRYopwxCrKiymFTVWFOlFCeAWkCtn2nqjRDLZ91eQJAV
	 os7Sd77HBQuWvzHp5H00P265Jh5AY8IcqRBXtFCluocZyePekrGnIpsahwmGL7cohwULw
	 1Zac6e6BicgY0b8jN3t8dsQSTOlj1aro/oCI8iUkPiASqNKLdUTFOdXhaaheBNN5gF9P4
	 l+9auYP+YtfFmiWVGsZlDGRkDhZW/U7Z4Y5K+H0ZZLDnCiOvpnFFA/SuYufSTpPhjChnq
	 pINkj8kB9ovQ0hEIf3JLQX4BxJouHjFZsI6O5uOidZ6GyclVxHLPcKhZmce0qk2PIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
	b=io2oPkUm/EksWZh186aVhacXvxy2BKevu8G48M4d8Sfk8b2gDRwrp8+vVnLumoBUcvG3
	 +lXfrzjcK6fn0orQvcHDM7W/Cozec2yNnbYlBilGdIkyV0AXPgkr5OpBGNcynACP8B27m
	 hRJDy1iCnevz1NsXy7M5g57CTkVqofPCVheYYSeqkw8r+5L2a809iqfVqVvB60PMOPzO4
	 lwSx6MEqShisoqAZwfGkNjjPRSBtxkCWZbz6JUoNnB3ClNZ+dEbE7CRJAex4JiabX+o16
	 on6x3YNtUGyJb1aIKMyjpahkY4mFOsn8wXQTbJzChbb3ecccMwIg6yeDgv6C7sC5UQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/KY/MVE";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091F9606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 091F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k8oQ6UVw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/KY/MVE
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B6Lo1859937
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=; b=k8oQ6UVw9S+eCZSs
	zXANI/WkDUItDJY968Vy99Zi2OOojC840pAnRHYMawCKAlJUvXPoLlTUC4s8zZcL
	YtdDipnO7CaQvntK83K0zZh6CS45La68aOs+IB5N0fXxnjANZfOiq2T9CxNUM+Ho
	TspyhEJAkVsrUOmdP5cFtf779QXfafhkbSGlnbDYok/M1jr4pi9bWKvg25XQCA/A
	rB7BirbcKvy6HaMd46hdGMSaYIgSDrYxaykwhN2tKQ5yRL1rqaI9oxKSZPUOlv4I
	QiqfAhPugEmgoaDKQeVLvFlqJ6CxwAmnlWxKw/q/Eq2Y/FWNM0mMUk3Q++1WYwZW
	qcDoBg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn534mx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:11:26 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e7c8ba388so2372841cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415885; x=1798020685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=f/KY/MVEEQfMVgVYZh/5wTOOqvEUWYRRee4NQtWANvaYOtxsEBzcY/FDktZMN87aPS
         +1zK8CTjysT/dFOWYtmo/FMx9il8FTLrp/hnAQqrgT0PnaTu4n7JVSXgR5sj6NX0R7xj
         nS42KnvZ5g2RPmdAS5Fiyw++kNPwlWOIcjhgp4yx9wc1CNG8i1s8rFdzJdUXs78KYdJE
         UFkU01EVAqZ6ptpSU9gTg5mYI9/IhjImd30Igy/IafYrYATjp6kzBkkU+YL6VQMpzoKk
         4xXvWlb42O/h50ePWQGng1leEY3pPogJn0Ij/N5DFGZ8w6ucVStlh+ogwAlKW/uxSuDK
         HMMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415885; x=1798020685;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/5bdymiMnpkjA8wqqkcp5blC0SF8ONiEUL4885NFA4=;
        b=1PQHRlRzAT7g0cW2qtSRLqX0g0fN+3f/VVtiqLqPBLxoc2wZVwNcpzZnbTW/AkD8E8
         Di8ufacRivZeEYTUHihZ8Zlit7xh+qQsUo7I57eSixVfo8TSYXuS9B7Q5AYQvE/Odpm6
         2to20vX0RDntKcEWBIrr871p+aaouHNL0UjZOmlSCYD7ybyRKfq4Tr+wZJ95wwyQeJDb
         fx3hmTpzGZ6dhjyOgrk8VYQhRDuMD6VtNknu/2K3I1J+5kKDxDJYzXOyub8AeGYdbTnM
         M/p3iXcQ8VWk5JpV0/o53FytAdzryZ+iqI0ndFEm5vu89MqD6NghobDFPEM/iPikoYn9
         w1Lw==
X-Forwarded-Encrypted: i=1; AL+hErHMQzo4EPo0/fi57AE3frNcyS28VhQuBYsLCDXFcod9povNlXhKRm+tmV2MEb20G6NxxBXHhbxmK4QXRf6G@vger.kernel.org
X-Gm-Message-State: AB4q+uFrqBdVgRmfBQkekdhCmFt+OjFaPXTmdLbLPDyysrDYTlnXrggd
	2KXxMFEWjIuOVh5nW71uOiRFSbOPuIY2nNrqsGvwq27CuWKAEyT5/CWr3a+oOqtytkS0esbBr+b
	psBLyrdv7X9Tr6Z5IszzCshZ8tD6ydo7Ej6Np9jjdzs5ADjEu3mH56VxQh/RXGLFNe8ND
X-Gm-Gg: AZFdTZeTU27esP04HYAhOvdOEnhjqvKnAnF8jGMai34TFEbZV5f+i1NwHVqK19uA9ke
	FrvmpO5yOiCZrbA9Y6IV0xi33ZMkjSb6wHQCCjhYbXHuj6czNEpNOIHPkyZHJNBym8WX2mKdNuS
	K8AhgvhAuc1dUXZEV+IBuCaaZHMVL0PCHGfSZcFRrZOJIZL8XjH9QOGU8W10X/6AICf6mpWQS8S
	wcUlNykqGai/fxpIuhumVqhyymjqE/Ko/EUjXUQMf3ZhFhC4wEv+bXjOK9fzv4/saqIPp+oJupq
	IROFM3VIdzjVM4ejktsohHOyWtZua0D57AEsjnlC6JawZfEVpMPK25bePN0yQD9Teh1R5EHNu4I
	7PvrNE5dtfkbHpJvn+9yq66hu2A4icjnvXxsuVfNdrSMOv5YjeI/djoLRzqfTPKwSkS92fvyK07
	vqZ76rtw==
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769831cf.4.1797415885118;
        Wed, 16 Dec 2026 02:11:25 -0800 (PST)
X-Received: by 2002:a05:622a:8b17:b0:55c:c4:1f20 with SMTP id d75a77b69052e-5603ddde5f6mr38769231cf.4.1797415884529;
        Wed, 16 Dec 2026 02:11:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm63867166b.80.2026.12.16.02.11.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:11:23 -0800 (PST)
Message-ID: <2ce79e46-62e0-473a-bc04-726d6c2a59a4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:11:19 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 23/25] arm64: dts: qcom: glymur-crd: add WSA speaker
 protection VI feedback
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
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
        Shuah Khan
 <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216080323.19893-24-srinivas.kandagatla@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 6dOsLFECuS7PmN7qaBX-dQs3vNT4qKL7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXzED5CcO2T3Ob
 TKoomMNNNWF9vBohh6L8JZm/UKO04hgmLu0Pkw35y/+And8Tc93HC+PoFsXcqsqSm+/EZE8SPO8
 vjTOqL8h/EnfAzWhfuTTdKTueSraJ1A=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2263ce cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=S_RkyD8Rk7zy_3mzJ0gA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfXwWs71HXOwR5V
 4vvUEbSmIqzeVldZZ3haONbmPaDDOOyfgZi5te8M4zc9hU++tMN2Eg+GCDXipTFJ78uoOlIOBzS
 wyoTWBqBlLuxC0cVrwfvWK/dH4HorNLYB3NCbfdQQK9DnUHQ9JibcFJoXc/bGN2g+q8iIF8fieG
 9yh3pdFNbpSSyky5llL7CsxbHq770I4H7wfbfBYENripQ3at2RD//+DXTnV6LzfDRVTRRbg79pR
 cl55spoqpbj8K1q6ZkMPx92AaWEU9dGY7lWz8nnrsoGqPSX3N3KaItRsIsKgRREdYqfdfNSQXiE
 bqYlu0LlPOAZuWvnjEP5pUILIU+QBsyyvngcGdKQYdbMhxihkWhBgz3LzKQ5+yutUCaponaeCz5
 jQuQKIiagLakNTxrmOIZgkdQJ6bILnVM9yHxh7mxL5w7EkpxlToC/msRRc7PU0f0SemcaB8C6yJ
 aPTu+RRaeX5032+ZNgA==
X-Proofpoint-ORIG-GUID: 6dOsLFECuS7PmN7qaBX-dQs3vNT4qKL7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160040

On 12/16/26 9:03 AM, Srinivas Kandagatla wrote:
> From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> 
> Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
> ports and the WSA macro VI capture DAIs to the WSA Playback link, for
> speaker protection. The speakers now expose two DAIs, so give them a
> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
> 
> The playback-side WSA SPKR codec DAIs sit next to the speaker-
> protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
> buses on the same WSA Playback link. One MM1 playback open brings up
> both chains via the machine driver's multi_direction_codecs flag; the
> SP<->SP_VI control link in the topology handles the DSP-side pairing.
> 
> Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Sashiko has 2 concerns for each DT patch

https://sashiko.dev/#/message/20261216080323.19893-24-srinivas.kandagatla%40oss.qualcomm.com

Konrad
