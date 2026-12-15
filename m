Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346811;
	b=MGm7t5ctnwxXCqGRihyqS7YzgkEQMA1tG142Hr61avggTXpaALZsXKj4qNWFTVuedeBp
	 JIaRhcAFUfi8+XYzFhuVoDpvIRrKOjhtiI4wrFWVuEKEQVMA/d5cF2wQjAFHRCwfJwcgO
	 88u3rpddjFqhC3lg3JbRR5H1eCwl/Mi61pCzIxYgg+G7aedNgtwV1hqKdo82ZXSm0MXkJ
	 18JGFi8C0vFqXx2nvLCPOsZQ5+TWFlC8nBxRpDpLnz1ZHRe7zdSPpoXRr7biJv4bD0fvy
	 4ytH0XEeiYzRBmUBA0jSyQHr419SDHR7KY+KwVDIOxXvOkC/tITDYsQQEdQIpCXlP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
	b=vp2IId+YzQtPvEX2yz+AdYT/azRf36J9CEH3WNv16mQAH5YlKpAI9XtFX4YHIT9peS6D
	 Au2OXARuqPZrxemdPuJRjQAXkz6Gh2Pbi37OBotom3wKT4GJoZizw/fkygYeFNR1dXpsK
	 pRP8B9q41rSt6aNrFtz1IOC5R82hT5K1XebuwsxlcqJXGQlAnCU3eoE6aKuQaYvQvOlXn
	 +Jdk8ZmslXoJjdotQCxRoXuodXlI8G2PCeJmR5oUpefIzUqOq272vYOFsFAHlhe4YYy0A
	 DR1a0ZEHySMVpdiLnrV9c6n2fLTEEL8GxuludSch/rnHf+REysg5olAeD8QGS8A1CDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfhwmlIJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F063E606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F063E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfhwmlIJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18AU1238277
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:00:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=; b=dwOORGVSb3IXij6g
	eHSXoShHJQPzWs+pCqy2UjXelNcX63NgrvOhxTlQUKb/Al7cWgGQGZmkcyFz7Oqq
	PTcR8+xHuBy0BkecB1Cfm3AbcwDhG01UUa1KrPM9MskJS+AfK5oG3WBr9J3kR3lF
	vE/R/z4DndvcRJ+X8Pdk+nmaqTThJOJ2RyvqVRzKADElSxm/JFWzNPGyX01QITqm
	l7xzq5S8chwTPPSO/on7RlHoDIiKlqwXjGihKmWpN0PCrvH10Yy7FhBwhH+pyAde
	ULeatXmknhM9/EE9l+wqnd/whAbI0DwonGbCTCIe5j2ICiP3OZUcz9V8o8nG9qiz
	tQJw0A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjggh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:00:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso1002291cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346809; x=1797951609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
        b=YfhwmlIJrdEfspGg48kIvmUoDBcxV/Zp4rSyxoMhKkN7v13Quro07jZUAwSBy3IYZi
         xZWQ/4kV9xNnJ+Gazdp/JZSnflIBuipXr8jLcn6gxHIYyVSJpxRR3Q9tH1O/H6zfofsA
         LYsQtB9rVyxWgADAUuExY362gLeamLi7HXp+wNEnxn6JZFW9r1AFbPYBX4m4Ku+oahDw
         6jf1psm98Yr1OBqNDwUf6O1FfQkkdFI+jTlFS7xn77+alD77fn5wao2fGPxA6g5Y/xb6
         +vX5K24LyZGx5RjT+sFf39YQNKilt15hVVEgKm6A95jhH4c/Hpk1ItFWi9QKI2kYDUKG
         iEew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346809; x=1797951609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
        b=rwki8NllIJmQde8A/ABVywVvayziWL+cxbjFzxX+pLkWQlVjrx621Iu6k/00/OBJb9
         M/1El+3mlDrun1fKsTNgpRvZgUs+cCtS9aL3mdYHOrpGx1dQTuhA11nsolAbL11asSNX
         qEBkVRBpKSOaorfgThxuAkeaH0axW1GWe6gMcDNtAa1646/I6mUkZsytnF/T7XvwgwNj
         djp7kYOcjkU1V8gNQ2YA1Poqva870f7dUZuGkWcMk77q7X1OG1VKcN4ult8kBTII5DTy
         KheZqAucwBACxHSGpIpM1UC0nqidixLrklLl5yKYTBv7ArKuL7IdTfX7rIOJWRT+ZR1i
         Cfdg==
X-Gm-Message-State: AB4q+uE3rkwo9wAGwNUy5sGnHmzskQM9+so78rVplF8q5N1IILkaOiim
	KfplFh47S1Aji06sL4APr7+jZ4+trvG7Q8R+BUWlWctVWmnELz4vSBS34WHTjnfLpV3QweHq8Xc
	lmTVytqU/TU8bVhL2AjPnENvoKLrg9aqRS0egk1IcRokIyZhbe7Bd/GHVLHRyksTg4g8y
X-Gm-Gg: AZFdTZeaVen2CufmuIQj1HWWbFSK8CK0nkzGyhm83haEwA0UNYbAW/xnO4StztrhABR
	Ced+xfSPbD8ZKauQFfbhKsbIX/trM5/1otNmSpiPNoenJx3A0cdvMcbvZAHIiSAbVrpPhxhZFve
	AP4neVnNq/eqJrGcv+2xEnCbgzO6n/l470ZlIFD14WgbxMggNidwsshXdOHfanQdgb2YshfFC2y
	KjMxbIKvaogzTZbnYwtrzpuGI3DQF4WwkLVG2lCbPXmARCZVUZLCiBvhnIv7qC1b3n6M6o8Q/XR
	SPbySX/IMnptQzmjEvTY/hJzUxp2FuBqhp4RHxiAYDl52EH30VNd2R/hEqgbbvUfXxUeegSJtFi
	mi2r08x7bvHTm4+ysuoma0c6SLuqbj5fOnSbA77QFrvxkkzryPqKjN91K5/J9bbYqUtkjlME=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr240268011cf.4.1797346808917;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr240266021cf.4.1797346808054;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm756132a12.30.2026.12.15.07.00.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:00:07 -0800 (PST)
Message-ID: <bf747ea2-a53e-43ec-95bb-a0fe7791fdc6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:00:02 +0100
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
Subject: Re: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SWNKGe8Ns6434WOR1tLxqEhQ0qxWkoVK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXxSAt+V2b+eO6
 f4YYPcqKVygEWQhE9jGAjvgQcNIFlIZrMfY/lQcyM8gLhkLreZJyyct/qSjvkq7U1Qe9E5AAym4
 TP3MZSy9HkZaizWKqjkuGUWEh2PQVaTDsllyIglBvsJoKTtIW339XX2JysR2dP1mFwBYdC0vfl/
 nT16NeJgwBPvSzczwNcTEflQCP9h8Wr/3hhMD05UCjP25Q24diPmH+DLnJz+m2gMW0423iy+n9O
 krSrRRtQElb3HipFJxRbUkMHFo6+nwXpbaWKEqJR3Hq5VicSRhx3EipvlIN2vwExvX50B3BekDq
 /rOZlTXEt7/UuSuGC2Mrjn9+4otFinaZlYUD8ccMdfX+AuJjZn3B8VWyVBqrAsBf80TuloO4FrE
 AB1iD4ePDyY+IsFXh/RxJP6kJ7tbOkI0g3aAnq1idcJTuncrNKXy3q6pix8F0qncpLSGRgPl/m8
 7DqLjLOUyTGz7JfA3wQ==
X-Proofpoint-ORIG-GUID: SWNKGe8Ns6434WOR1tLxqEhQ0qxWkoVK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXwZMFOoFB9WL9
 tDH6lFuAhiepkTWQT9hxHuE9AVFNU+73luLpGXcsrBYDjLB2pAmVgMrAAZFUQ4PRPwLeCll63++
 n8Sd0zXwXoBu+SVwOnEt/+ozW8B1Y1M=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2155f9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=HSqLHJRYVueDq9Qs-28A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Use mx_count, mx_index, gx_index and bx_index to make each rail's table
> entry count and corner index explicit when building dependency votes.
> This makes the complex dependency vote logic easier to follow.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
