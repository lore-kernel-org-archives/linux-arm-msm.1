Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039477;
	b=AkibwWFYCiDMttKX+UxzfIoJjNu5MCd6t46WMhHXPk4vs93YnBg8rqclOKMGbQ0v0dDb
	 VJ+Dtr1mAp12tJJkOWMQ8pxMghVFPcbdY82oK8aJ5nmKCAu4BmOq5igUV6PbgmkNR6yNy
	 7kA0u+SdUceCM2phwo4bg+QGTnKE2TC+z7noW+nz+dTjQUbBnNdOrG08qpcI3gHZtf1lj
	 Pw+LxdiwD4DiLdZECTANUq781E43Zr+xV9snF7txRzcvFXDOvqeOQSX0ktt8h7lbl6lCO
	 luCw7ztSOJbXgrsXWRXF09dY7B0bFOvGnehXCakQTrFVyKNyyZKSpFGffN/T+H3I8xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039477;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
	b=nCb5uf2YKBVhoOUXbGpzaszx6holvX4fuARHk6XRrHItlKlUlWN7p1bl9Ig3b8RkV6kE
	 VwHinqMjTojYzDSMZtEZlnM/kWHhAuRswx7mpkYAtTjuSiPIL2ZzdulUrhneH0yY2nKYW
	 cg8c/YpygFjWtHPVjqEzsRPZXWLWAxdHZwhyBE/1rvH4qXqCagvhpRr5lEek3X949k0pq
	 fELaV2pFc+SuCC/t79a9odZUzOuQUlhrjRGkaljcANEkYVQ24LEidOaqZPamOcf9mTwgw
	 3vCtAR8zxiVZbsWeFxBW7GX4ji1gpVnYSc9MR5/TF0DEsfwT4PUWTosLfELhykpBLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jq7gb1Ue;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UHgMzDWC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2872C606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2872C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jq7gb1Ue;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UHgMzDWC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2iB3018036
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:51:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=; b=jq7gb1Uew6zhbwAL
	CyUjCU5gOq1kMRMRDKm8tG/iK/p0hmhYxAgzhmJsCuShv4lkt+Y2S0f7bWtCg98H
	GOP6x+ND8n3njKgNqLYcoIfNLhZ2Pq7bk/+UTwVd1zkOO13kgQ9HnjUv+WzTWBaB
	nMRyj0vKIEnCqypG2XYEAHM4hmxDO+NyVtGnp44t4TDNu9TglowGvdJf4BMI5r+F
	W2jmu94wFpBKgPpcF+45R7Ct9lc0Sn5wE2L40I3XgQ2AWaArTFedXYGwXfGk8gTa
	wOplHpjyIkaEdYJpxTO2z/W1dl03VX6L0ATZZOcYyJJdyoSxOt4qf9XdoE8g7WZB
	ScTZSA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphgyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:51:16 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9212747f4a4so12081676d6.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796039475; x=1796644275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
        b=UHgMzDWCSjmuVTC7VIuAH2gGJf9vC4sUAweYxVoxGMOpswEPXM2IyPo+AJxBmtrcZf
         yIECWHKGX5cRdI4i0cOdPKb3WLycdRFW5RieuwyH4+mPiBFtT2GZ5/fWBI/6Mfikc5Mj
         2vyuCUxljqyEXPxtjlU5Nwu37oTVH2o8/0ARUW7S+aXNfwO8ElDiUPE+YwvnDfOZNsZB
         XJSjbV7ffwZDIaSTs8rl1ro3esvdRHplYrxhofQi5/yRnqexiGqfQxQeQUjh0Hd+bbea
         943Kb/Qa1Sc2cnqmMOEZehEwW5Z1UZFK3PalhP7KcsQMkbzLJG7sk5UdoXRoU9bWi7kP
         aV6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039475; x=1796644275;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOvEFP1449mT1W5cf5glpDg7KHxPYXfrf2GzUTCtBIQ=;
        b=prsb/R8qfw1EU/JDFKMnZBSz+Yc4Rarj/+P5nJsXUn2NMt0qun4T2k5sNN2rO67ud1
         tjzq5Oi23LQnlMy7YLVsliCxnOsnT33/IMhsa4z8uUTt5RXnhDAPOY1nN4EQ1d3UfBR2
         pXtO4+T7A+f+rKvXX2jd4tvJMhGEYup+gTprXwa7HnzojSiAIwEmDW6LlT+8/n84wziL
         AIdfu8bsFdZcx0CkEM2Aq5l6QuymmhuUSztP+daPvs3Qjtrg1GMDjaq1sOX2fHsDov0c
         SnBkN30QKOVLurmm+/OJTZbLgOK7Hn1xUjaMlhZ1x4tFrkkrjdVRJHeEXZHEv/nRhWro
         UHog==
X-Forwarded-Encrypted: i=1; AL+hErFqgn+1sEAuEEtpqkqvE/XzoOMg5nZ9qGxyRdehw8+1+qdNt+0lAidURAXHeuVe3cEvDCUo6h9Tb5/ZlGDf@vger.kernel.org
X-Gm-Message-State: APuU4Z/41tmRkskfAsNUhhP2x8iWSLonaDB0Pan57D6Zck1FxkP/EtFH
	rGDTJxTJ/uZ7ykDLckac+A0YD0bN5ladUYLQM6rNQOVkHfRxG1DRwGhaZteBTMnsublZHIdAPpI
	fCsH5j6QPnfutQERvagha1adphAzYi6zfCm6TO1sgJiS98n/+H3SWUWJUWPwEGUI0Vlyu
X-Gm-Gg: AZFdTZfZ7Pd2tvFkoHxB1sGVb0LR89vCfxBU/y1QSuR7JTQDuEhrQy39brbuVEwVfvG
	jyAMt3RokqtbVoFAQCZR8s8a1CG9TyWYfF1jJv0TKOOJc+hVXtDvgyAqmGVZTvwpbQKaSpNdEMx
	TCV4LymVv1AhhwHFsKQkdvM5SynCRxniBlWQP/dcHRqcB2zfFQUYijAHR6lVxMik79U8ssKLvui
	VogBm0QNGeQ6FhO7T/YGt4UODqux3AEJj4F2HAxrK3SK/X7FMiNeGgXOjDxHI/YnXeMcGtNO2ct
	+5kMHMvgG7GcxF5+waK96jPjHOU7YlB72qTKslPh/bMz/1gb4VSIT8KTRwYWXX81idoLtTQtGfI
	e8tU7OW85TOq4exkfY2q66Q9Y5PoBOsZvGUowAfUHOC8Z5nRwh5o32O8xL+wT/XDZkTHxOy8=
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr817627576d6.2.1796039475453;
        Mon, 30 Nov 2026 03:51:15 -0800 (PST)
X-Received: by 2002:a05:6214:21ec:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-921349be90emr817624526d6.2.1796039472859;
        Mon, 30 Nov 2026 03:51:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14405285a12.28.2026.11.30.03.51.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:51:12 -0800 (PST)
Message-ID: <26d867c5-c3be-4b40-a958-7e43e2f4c3c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:51:10 +0100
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
Subject: Re: [PATCH v5 0/7] i2c: qcom-cci: Runtime capability detection and
 improved read/write
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -HrvqG5uS_HoCAOBBwsNejg_Y4CN0SI6
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d6334 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=eBevWOtCXoc6O04Qp4IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfX02JjKmpJ8ePC
 z6S5x3N3vHe4m9nQ2xkHMCo4FP9gS7A45CxSmXr21uf5wrsc1SUIMWGSKlWKhUR0YhpzDcwcXbg
 ObqCdfQqqq+dinsSzoI/IRfDtRGhttE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NyBTYWx0ZWRfXwnf+FB6+uBrH
 9d3GUjzTqmS/aslKpn/aLC1uCQ3AH2uo/IYiX5wzWIkYiFT/VIuEUpxXEZTAZw+g4RT462RWL9o
 BBSmXEfCn17CoTNqtgZpazaYNkPzB9uU48euJp8UtKzDwBRUv1dVWT8FcCtvTL9Wn2n+zQMxMGO
 RRAjazmnKoP3x5jJ7ysNh1E+yQnsFQ0QCeBI1LkI9RQmRW6/wOchbU6qVv8yEFOff9yZWYEi3xQ
 VnppTBSEZ/eFdu6TdyeAcsDPjAE0M8Lst8afM4kkji7smIxfOenICVtT1gZh+ZL9G/tefCbITPP
 Idw2b7sSmRNm7EEYKgNpKiJpjBFMP0wcm8L2arm7GshWmRR0vk781ytmZthkvK9T3006WmZ87G/
 z66cIV5mLk7BKEiQX260n8AlvuyqxMEHMp4yctjSP6OA4So9tKB9ag8p9TSR7pELVYxWteyBIg1
 IcmCV3oj7HG/Tmgrbiw==
X-Proofpoint-GUID: -HrvqG5uS_HoCAOBBwsNejg_Y4CN0SI6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300047

On 11/30/26 11:36 AM, Loic Poulain wrote:
> Improves the Qualcomm CCI I2C driver read/write in different ways:
> 
> - Capabilities (queue sizes, max transfer lengths, supported I2C mode)
>   are currently hardcoded per DT compatible string in a handful of
>   cci_data instances. Replace the static per-compatible structs with a
>   single version-sorted capability catalog resolved at runtime from
>   CCI_HW_VERSION.

Sashiko complains this patchset fails to apply (couldn't find base-commit
and didn't apply on Andi's tree nor on next/master).

Konrad
