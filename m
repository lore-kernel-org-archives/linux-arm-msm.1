Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528372;
	b=2xjk6UlXAIAK6p9wVP3kb+MrqiRIuj3CrjG0GUFMDjgGis4mphJGJM3BNtHa9rloi+PQ
	 mEvMktoNES7Jk5h8cSVM8BnZpM8ST3vqJQTNuK8ykq891fM6dQf6o9iIiUuf9v1Fgkw4r
	 Ue73Wir3tDbNA8js70U7kYsdpqS3bvFqCCRMyBn2leDhcOYhDzzeoQ6CkyflNGsD0HXNq
	 qrTRuS4MbxiNLUNdC1oovqqLO1HPJDcQD4a/kMA3BP0L/U+wUaB1B8ikYNkxCKnaoFbJN
	 KdHTvfGk7ofVJJzeR9rYLknB+SUu0zFDIX2ZfW21MKAzJdwiXi4bZHcdmoTs/wUM9vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=;
	b=has831vtA85PfsBOzrlw6z2B9v+wQ4mosveAY6OY5r20AJhRqMreU91Z8msQFUUh+4Re
	 s52alCgDuH2+0CXp5QjfbcvNI6rxn75DZk7feCphIgT/oRmEBGlVWRL0Ppi9nbXRRgGci
	 lhrOmPqVQBaPB+yux4kEKjk5eZIbQ9lAbGZaFEqvDx4BllAlN445c6B1Ksqh71mLfPZ/A
	 rgbhUEv9LHRKQstvJoWR17gycoFnnNigfCGuQRMS99RMdfELTgx1KOR8YI5MhN/D46F9G
	 N7MAoHY8EyHxGMneCoy2Y7pfq+Hk0+DeMLDaHbrEKyvna+DiDpMfu/GuXhd8Dwyv5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NyBOMBqa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tz1WG+Si;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF040606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF040606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NyBOMBqa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tz1WG+Si
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHHMFHg1264288
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=; b=NyBOMBqaO8cMw8kP
	dJHcIuCEW0WyBGlSe5Yuu343yZ6nfsBcjtuzEgWIzDVO8ewdsziQ7AKkOs1ly060
	MBXQqJsFiSdwkOh+e3ZMKF89sFaaNuJ+zaSnLKVyiKd+txPj2GigAzOiLbK0o83X
	A3TN0rkyp4u9YeSrmN2FJ2F2XoCMKvgTJWHhDsqD3zH7rPBag2WdbHt92CYtXoXv
	7G75Ls3nlew1RLXrn9DOh/ed7HQosOWKBCMTvv595FmLaZKTQUz51fIDWS+DMeqs
	v8GfdWqoMPM4pmrlZ/MWW9TA7kCr4n1wAmqWO5EsuL2BizFmkV4oh78xKqBwTLh5
	T58yKQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3100na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:26:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so117847285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528368; x=1798133168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=;
        b=Tz1WG+SigESj32MftZrHVL3AW4OEk65D70g9OsmdScliafoAYBpDmuJbC0JvfD3u7F
         CFaFy1NjIjWMrGVCjXZ+0HTVOONlBN650wu+4mouCSsgt8lSBN5dbzpLrGgnhLAzSpOq
         wx9Y+G8UO9TflUD8W7Jvo/6roib7qyLI6wzwl7HaSe6o1ObE5y21/R5MNIw+EaZAtq5S
         ZWxNYJidqB4sLnCoKYPaugpmV2HvUKcMDhOJBh3dah5KT5hra4GodB5DsExwuTMv6UGz
         8d2iLBra8/LvsWHyjOW6XIc8crvg9kcwzgqurSYrZhsQdvz59WNMDFIPaor8jeM/Z7Eb
         ca+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528368; x=1798133168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbfrvicvd04U4BQISZzTWxAg1G/7HJDKVFuVbRO3EcI=;
        b=LcvzxnqvpVlpyZgYG8j9AkIusbyPBVxO4kq6jVdFx7TKFoAy5o7l1/m/a+Nt7E59k/
         ZCQwWkUoawy+jwS2QhQknzZqmafDqLnXoVtMwJMViS26co8vvDjWhheFDF+tSRe/WY6N
         4SVBE0X02RNjP/u2Fcgd6gt7UqHVnS1GDizkTi78Vnfb+nOgZAwv249CaXgDgS9o8Io2
         te3soz8K9pkmJKNRrKedl+QMGW1MZJx3wqVMfC7qyrJdWvyz09KRBR5dSvRXRzg+t0s2
         jcIInROsETTaOhidOIrtBhpv/+YZJH5POnjG87uyBRtrbthtRTHFZAqqw9gRTkYhkgsj
         Bwqg==
X-Forwarded-Encrypted: i=1; AL+hErETHgTVol/alkK4b7QZChviRcGkfqwPJpRkdgYb2I1X3ngYPOtjyEWRu5RQ+tMVi6BVFo7cVJ6Xcp6ob6o+@vger.kernel.org
X-Gm-Message-State: AB4q+uEcpcEomDTgz0brUtqeO30A3aVHMTXyZruiRmHvaIyNM6MaZhR3
	YgmghSsXfZN9YbdOlDM4fiviHmUiW3MLz75/3Az/BqMrEf2dQEaeJx1LIDSlo+ASxQkfBPP7Hph
	zpNoqrjMDEzfVuRiBDJWMQkWspErrNo8z6b0m9FalLJW7yBt4zVnvS3vndvhR8+7ebHcP
X-Gm-Gg: AZFdTZcsLok/I1VaNBWcPGaqdaTtnPq/KZtKoOt4V8gSYA3n34sbDTkVlwY7beDihyN
	iZ9CT8P94w+cIS48VIN8Q/vgCAlHlFVjZGlD5c6iwxBtTrkDEQ8cLvNYxgApjfA6UuO0q7U2WkX
	UZLA+yhzmQruTVWyd1VyB0xm5qPlonbDh0h6vbJouryXocn5+tTUW/WEQhqqstN2Cgo1v1XLIQL
	/fLg+rywohRPeK3cdcrbyQgCW6/u3PIlV5dv2NGZRX22U4yrpfJ9QnQJtFkbQ4k0FwCoY+wQ6EC
	n04TxMdtehzrYvLtJ7flTpRJ8j/kz352ll6E3vGJfmVOWuQbgrHwg9jJWzDl9gdedUcrdr1WGay
	Bt44qlrZfclN1GEKZaaInhZfEg97PvI9J2+TZrPub3073VIPgp9+IHX0Q5XIeNduw2XO07PMdKz
	p5XaCgulsvaw1eGzTEuYh1ScA=
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr503420985a.28.1797528368011;
        Thu, 17 Dec 2026 09:26:08 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr503410485a.28.1797528367322;
        Thu, 17 Dec 2026 09:26:07 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1c9bsm193025366b.46.2026.12.17.09.26.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:26:06 -0800 (PST)
Message-ID: <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:26:04 +0200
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
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXzMk7xQPWRgTq
 jOjxizOCnUxQ2BWoItQVl5CtgluQPZLp+GZHAsW+/mCPbOxPWxLvKq0VdfErrcFs1O1nLnlk5uG
 Hb9dXmWh3gS+XpreCxJGVQNmpnN06Cc=
X-Proofpoint-GUID: kOWeR-UOfVLgXmTOBZYq0PmQB_6oyYVH
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b241b31 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-5tTMHeQUJGRlmB57bsA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX5OpP3P1sIibb
 autsY27Z4RHIbZI4myAjJ/U+YPiVTM0y2ay0nBWzqb/E0NBDS2isO3JvDKP2zvNxOQAHhqMBoTI
 8+ZZPJj7kzayNzktkUouu7w+ADH9qTNTqxh75ZIGIdMT/VqUrbnOS2On+q5rRiPI6FoDWn40eLj
 /ou7sLJrsXNXIOTvyqVFdbTvzBt+pblNRTQdrtkAP5Zyz66tSFj/Bfr6+kv+REZUdL2NqCI7OIA
 FBgS6rESev9dsrPQ2UgaBTO1iZ8Z+GXByY1kaDoJOIZcnA+mtMNhVwXuEn3RCjnmXWJTk4jzIUk
 0LVGrz4k0Wu1cd36uf/LVO1sykHghvxrWQ+K/36eB6KYFKkPZRQTd4uDbB1CHThO0RzNPzsVxBy
 BYHLMXPnN7rCeTk7RkCLWkK74sdNPzHQsogoNAt3wdujjaeDBqwcRDr5Axh92xoL9xkE2ulv0P5
 7rneJ683cBETowKR+Tw==
X-Proofpoint-ORIG-GUID: kOWeR-UOfVLgXmTOBZYq0PmQB_6oyYVH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Hi Loic,

On 12/17/2026 12:53 PM, Loic Poulain wrote:
> The TPG subdevice does not set an entity function, so it is reported as
> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
> information test.
> 
> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
> index 518bc800fd4a..33524e7ab59d 100644
> --- a/drivers/media/platform/qcom/camss/camss-tpg.c
> +++ b/drivers/media/platform/qcom/camss/camss-tpg.c
> @@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
>  
>  	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
>  
> +	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
>  	sd->entity.ops = &tpg_media_ops;
>  	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
>  	if (ret < 0) {

This seems right way. But on some generations we have entities like csid which 
have two functions, it  can accept the stream from connected entity or can generate 
test pattern.
So far test gens were implemented using ctrl framework. So we may need to add this function
to csid's generations which support test generator.

~Gjorgji

> 

