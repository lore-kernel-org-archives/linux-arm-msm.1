Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242341;
	b=s+YY89SPXTzuYAbhr6moG7ASlxRzByGfps6fGetHObZ17HgfpmF19Y/eqhgDvCInh+P3
	 UtogeIB32PPdzCwR8q3j+epkV+g27coaSfS0wQGuLY0vvNdAhuU3/WuZtH53gJDXwEi8z
	 IQViLJEBNCgFH/HMaX1Gy6vaY8A49uOSRWSIvE181gEpu4Z3+MvyAvp12PbEaQ8DNlppk
	 83awk7J44slNJYYjzhzQyN1rsNopbA5Q2cQWn6jKVIw5Vm119sAmPP11zQhH5f8NGzrdN
	 LUwQsK9G4iu0fo/Ui1omP041upOOQlqvkpU3LICNBAMEv9zwuNfcZdUJDqe7UCUyhLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
	b=sBLwZ6Xg7pvKDJn3c62AjGiPXJuFiPzpVRF7f3Xiv8m3Bn2LMVExZ/04xnfp4mJ0XMRf
	 r39oIWVeQ/1xVklwuDjWQgHbBzV3yNfGGsUYBkOAZRYldTtvwJum13yKDjCVrs+0karIg
	 uityys8L/+PyV7Qr5cyhFmltXETaSlz4qVoL3iIUc3N/K8R9SuKdnnX4vnUgmbTSY70ue
	 ggrAbgm3p2TjHBDdEnnsDvC/0SGBk0uWrviooolsCtL+qSFNK7XZhVX3ZXBG2dh+JkwXl
	 zCOqrurhZGbYfn4bwHzX1nMUZO7/zavtzWWd/wql1+W8rbpxofETTkrO1W33YGFa+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBALFhhn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIwckOns;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EB1606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EB1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBALFhhn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BIwckOns
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vdmf2988374
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=; b=LBALFhhn2e3DjVkL
	2rov/8rtC2J4Zecm40crAsNKY7Uut+8QixggKOpddua1l1SjbwzunuZ8jXq099KG
	g8awKTvBaI68dE9yP2DuQMd3woaHvlyGOfMQgoo67gJjUVpGEpmACmoJ7+uO5GDf
	vFHjj82hYYc9Yk86uU+HkWkrYP63DrBWbvxAeFIma2DtmRMQhgc5iLv3XzhkTIOg
	gZyv87hE8u6jW0cMuhb0tg2kkNmBcyzYODQWVUlXyTV1tmrwG1J466tbPcqP2vhs
	gjVluehICA+Zu1CpyS3m64leaYauyTODsZYXFPvw/z/WMrUcB+Ylt91I3HJjRRuJ
	Q2wABg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd987yu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:59:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso11026521cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:59:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797242339; x=1797847139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
        b=BIwckOnswpr4asgAEyf/RbZ2v+aryZkbVIptkn83lbAB33ccHZsrQyCfTghYY+CVAO
         4wdTd8x/EnHcGb9XMfl5qT1NM1oFhOvHl0TGGSUOLdf2JmueRmPulzaMyuicZtEDJ2EF
         5Yrzr2+Tp7MHWuAvZkd3DI0tx5jPjF7qhr52Zn2znb0/BTDVRC0jGqqLlCTfKtMJYoEE
         qwDeplEVG45wGiddkotEPKmnE8ffsAiOImRLTzMFJbUnjJB3JLC0MKgV63VGhOqq8iZc
         GEoK4RQA1QZ30g88jjPfnrh/e+Li+wkrTBqZe06QAiNETA+LzSlUiuyG69IwQKr1fCWd
         Vl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242339; x=1797847139;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRm1apselSj+mbCULi9a3L/ZU5BSqwY/bMEK+ooTnf4=;
        b=Tv3DT+LuNhQNh0pRT0p7kZf1V1CRFjP6TAeMu833QcARC6VjkXMnzgQOAeiqfwWuRm
         mKrRkeWfIZNkys6o188CHGFW/MbxMjMKmAA+ycYljToi1chw86jgF8t99dCkq/BBreHJ
         wEI0rh7KOxmUwJCkKFnXH/dBM/rWp57+5geKoVD+feRZLbLanbvPXYUcmug65/u9qFfT
         tf59ei2P0QPJrz0yW9HZ92JnqQsFJCcJ+zG+RdOKGEzSVVY8l/EQAr7nSFq8C5t/4k4f
         KbJRa8rdPqWxll+pnw4/ZfP6EBjFWpFfSgV6GNVkbxDdI3+B+p8UI1diSzM0n2CHArah
         gicw==
X-Gm-Message-State: APuU4Z8xi/xNNBcv+xIJr2RikMTbcwxr2d0Ad0VawMffcoMe4OXpTeQ2
	D/ecv9LHBdU7NOkVNzf4U3lAbMXh1q8CPNMPvthusWpZJoSi4jqBQFr4NUvq6Re0gE7NOgOj1Da
	oiZz4k3LQd2ajQ1+HANDzGEadLpgk/HFLhx4HGdw2wSH+YoYHjW7hUnl2yRMDdkc6JwOs+KnN58
	qR
X-Gm-Gg: AZFdTZcJk1rrOKKUNcpaUg2G4vB/b0TCXYSdoOiG0ldwVdEOlZ+x3nCo9MdNJIHzf6P
	rg3wFgleiBME9JsdHgKfaa1hZB49hBENPD5gOAGe0lT51jMbnGbF8D20SwF8vou+UmS4+RVgRtT
	xBJ8/FqtyViTwEZNU3O5mZZrqJ0EiZ3DsijyjFyOxrKpV8u4PqsLDi/COwcX5y1yCTJYiOF1R6y
	gER30FsQo6dSfvVUBaRl1Ne9vv6nU3tB4o721rD+BOsS4lKvzmPM3eiHh+VQndeYvHxhE89cEwq
	PXYph/rtAWTcqj2c0PX7sMLu6A11ipflRX7ae3wXIc90fY/pcH+H3AqiG6A9fLb9K2ij9IPH/gi
	sbov0Q/wXHwJuuIESjNkYXoS69qcSc9mY+/QmRPkf0KKfD1ouaNUILwZ4fTD2tL+dKZyXUPY=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125524501cf.2.1797242339160;
        Mon, 14 Dec 2026 01:58:59 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125524231cf.2.1797242338572;
        Mon, 14 Dec 2026 01:58:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178b06fsm158505666b.16.2026.12.14.01.58.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:58:57 -0800 (PST)
Message-ID: <0b56497b-64d6-44bb-a739-9939ee75f8e7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:58:56 +0100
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
Subject: Re: [PATCH 0/2] interconnect: qcom: Add Camano interconnect provider
 driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fbde4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=e-Z8dJKQpeDxRt6LrD4A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: R8S8DdKEsBgrpIzNoDAiiJc3KNZNQpFx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXxYLndtgpbwhL
 tZCFpK+AY4eHRVkKjkpzjUlMLVtsRrucVWlr5bu5S1z35szLcc2tFE37ta0ZG7Ge0siDKLLEtNs
 PaN9nLFW2gXHDfw7c5OiD2eZIyFhVXSsooOdt3V4tEgmb4F1wSunJ7i2pgrkGIVEZmLgXDRTrA1
 gOwy4Nm2dsZGWyn1f+Y8/GNT2gC5sMHm51g5+cN+okBxIwkvZtL/j4vq3md9w+IS/39S1DLvcmW
 B6C2WNKpRUDEp390yfK8igctrXxixLaZ2epiHd9JyhkqKtNk81JKh+aXLNdoEym4SrY9+0TI1IU
 TGC1m6RsMcenkFTRmnPBNeYR006rLdKjY8zrOLObOl8GfgXqKlMagNAyjRJdg32t267pkZc01pn
 J8sJ+mfIGJzUCDX6swi8kdJ19Up/aSgHs98q66w7J0nOGlZfNbvfxnR5Qy3oyvvvFbyoARHf/3m
 lGDOXvvYpckFYe9BrEQ==
X-Proofpoint-ORIG-GUID: R8S8DdKEsBgrpIzNoDAiiJc3KNZNQpFx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfXx9opFWBmcfNu
 f4VWjMyYjXAuMKI1A4etaJAA3RjWtFOo+hgHbdn6r8TlrA7GBlpKsK/10pTrCV59BRIjGG42SEx
 FNBKu7ZSICCi2AlK2vyd59M6KOIqlKE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140039

On 12/14/26 8:46 AM, Aditya Choudhury wrote:
> Add the RPMh Network-On-Chip interconnect binding and provider driver for
> the Qualcomm Camano SoC (e.g. SM7550).
> 
> The binding example uses the GCC header from the Camano clock series.
> 
> Tested on the OnePlus Nord CE 4.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
> Aditya Choudhury (2):
>       dt-bindings: interconnect: document the RPMh Network-On-Chip Interconnect in Qualcomm Camano SoC
>       interconnect: qcom: Add Camano interconnect provider driver
> 
>  .../bindings/interconnect/qcom,camano-rpmh.yaml    |  136 ++
>  drivers/interconnect/qcom/Kconfig                  |   11 +
>  drivers/interconnect/qcom/Makefile                 |    2 +
>  drivers/interconnect/qcom/camano.c                 | 1860 ++++++++++++++++++++
>  .../dt-bindings/interconnect/qcom,camano-rpmh.h    |  143 ++
>  5 files changed, 2152 insertions(+)
> ---
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983
> change-id: 20261214-camano-icc-917a4835fde4
> prerequisite-message-id: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
> prerequisite-patch-id: 6b773a8c720213a48612200afca8e92bc2a54f45
> prerequisite-patch-id: e269bd21662f9796ef2d3efb5e2ddd69fc9e4d8a
> prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
> prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
> prerequisite-patch-id: 93c14a6e995fd728c4c2cf7538ff815981fd7d89

None of these are required for this series to be applied, claiming
fake dependencies will delay the process

Konrad
