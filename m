Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961587;
	b=B+a06+XZcPfPaiulLYhYADZqaytrrkkHor0LwlaYzeqU9tSadh5/Xm2GzkZOJMgPpbQe
	 YSH1v/n4boaMo7VimbZBa5SN7MV15xdXcPLPJ7K8LjXv2wS/0A2v26x/oLHZeQGpXCG2Z
	 Jc0gNo7sz7UAD7/SG9xGajgxQW71LdhYr5y5IoSRNTYmt6784HhakdqpUBfTUPQNXjOV+
	 i6Qoo3hSO9tOxdHIjEn0ksqRS7M26bWD8kRyF3etYQs4aPkd/wbtiqUOS3Eo7TT2EaCxh
	 b9QgEeD1MY9n0/xYz0CUE3ZS5s+qsMQgcqDTrqIcuvY2ZnZKwAPSzkwosRIoWJOyu1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2n0IFYjaUsOEkzsiFH+Fa/Fz0enlOADtZl1SSwmWJmM=;
	b=1lFiHFJFvTOjg5IgcH7f0OwRbwpkp/Ot7yL4DzLl3eYYnYbrlBQfv3i8uyDZHtrkZkRJ
	 A2hg8uocohpEnT7JFWyd7TaGESdIpqficT/XX5Yb4mUPR7BZWY9JJItoHT/svm11yLCIw
	 AL7LpUyCgO6PDaUVDTgrPxY8fD0xc/3cJ3hu7Hptgzs1SYUedwV7kF74SqBYZIV559/j3
	 E+TZOftcVN7/QJfvwa+yaXqaypBjCbY7KyXN6+HthHzYCcxEmd2fo5mnCd4ad8S2+5AUZ
	 bZqrkqfqGMgbpDvzcUilzyoMqGQsoXTtwCEmqY5ReR7DUfkCVCapzhBJVpKnCbwSQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ky+j6rJM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0NPiE8E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06111606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06111606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ky+j6rJM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0NPiE8E
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALLlf3020542
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2n0IFYjaUsOEkzsiFH+Fa/Fz0enlOADtZl1SSwmWJmM=; b=Ky+j6rJMnv1StyHl
	0axg6DDGu0mXsBo0ZW1b+h7C+OM6zf0r91SjSJGOm8+7a7lzZq2EX2ChhAYlJwg2
	iXdkb5Oi6wGa7kAcUc36FqljZpDpCW2lDIAfHgAJN4ylj3nvo0aBRBJlCI6TW+Fr
	86eDyo1uaiicwcIkFrLV8j5OCngHYGZyC9MGevSZottBRwJxUYR3oNl0UQbKN9cQ
	AnmenS7RX/zft4jNykzXBZdg38ZnvhHJkpsBLaRFMCxZvEvD4WUmbAIyxp4LqOir
	IvfeFJ9NXm2wF/1XOAAWh6gNplN/toVBdToQKarXTfr3r3gtNqA8+Hb55K1Q/Q5A
	G1gOKQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqek0pn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 14:13:06 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so14035995eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 06:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961585; x=1796566385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2n0IFYjaUsOEkzsiFH+Fa/Fz0enlOADtZl1SSwmWJmM=;
        b=M0NPiE8El/g5E5naYrP01Y3UlKLo40LXP6F8S5DYgR+1rl4VaoHzKoXmtoPY/wNfPx
         bhDeDdRKFMxG9JVfo39hPJtBPLe3No0fLrN4ztNc7wP3Skdb4yN7h+MUArIO0PZDmZR+
         ewcM+QSM7FWMs4BCa3ZaHrK291O9kTXQB3p3QgJMAhHgweXNlZ/v9TI0D4dAodMAWA98
         y6Keq+ql5tK7cFBR4W9RQv0soLxztDIfoTBoGMp2X5Glq3/R0zQVDLY4ivqqs5ToD/cN
         AfxIDZI9yZhdKk4172L6knC11KApMZgCqrB4PV1KkUqpqr1bHdCZ8LnDh0mS1HwQrHVA
         YgoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961585; x=1796566385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2n0IFYjaUsOEkzsiFH+Fa/Fz0enlOADtZl1SSwmWJmM=;
        b=gE3y+ap5Ji0QzRrOwlGGNaa271rV166ZoyRog/o4uUKy9tsh8pADdsnhYd+KKajSVu
         P8aH0co6rmL3dqOMXeYwlFcRk4w/Vs6jWo3g/NaubsH7SuF9OS28hARdxIxoMTx9RAeA
         lesYlr9It0alK+PlEp42yzAya4104zFBYaggFgUSoAWsj+zJiCGXH9atCT+k+PopqZ+H
         +GQa81hMJQfRG2XRjgm3cioXI/dv7Gak9R12UD2VHLxTwuJD5MCPt8msOhpAP388Foxf
         gD6GZBx+spx0AFdgmX7z1T+cmnEu9qUNtSfWcWgSMi+Frrt2qX3m41Btv6TciMbHs0uR
         kGhw==
X-Forwarded-Encrypted: i=1; AL+hErEduOTUAd2WtFbt2Yj44rceJsj243crsRcZJd6CS1wpuLB91lEUQWd1jLggT7mvT4W4myTpnx88+WI7zqoZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9R2993cWYAd4pCvNQ3L1aGbrIzNF0rIZv8J3yR1hjCo8xzFdK1
	unmr3SSeLV/ts+3KcsEcRsuMQsNjp2n4zurpchDGpi6vTLZbSzhR9EO0h7J4MgOZJw92L2q7OkN
	jyB+J7RpTG1s+GVfKelt43v1pFTL8LdlSN64AuK6X+dAX2NV7MertLN+GzR+lExwbmiIy
X-Gm-Gg: AZFdTZf7HRoJbmlnErq0yf815d2HeHGLYZWgUkFBenFOq7WsL4ieADCLukO5SBf15Lf
	mM/EMAfCTTV1ta5FA7UyOgW4err2ZgXU7U1P7U0lucsOhtUgYzTgrwB3zyrKXeufDwG2Wm+6I9s
	lPOeWuJOzN9M7r0UkTS44pTN7b5W+8aNihCNriZHx9dsU+QjF5dyxFJju9dmrewmzOjOmKXtjNe
	iRpMuc9T9dm41/CorwtOpyNw6KzRy1lCt6nk6oFVyFdGoXNjFoThRcgwvvtDrqyKM585XZkxHS2
	dCpcSZs7AmLlCOxVfWCXtCu5Ur91uL/0ZknV0geYob8pDL3/C1hQ1iSRtaMzJhq0l9dncVQOQuw
	sKsBriHEM7tklXwPeLxOPiGUjzMNFGF3YqQrtft3Thnv3Ku/X8iq+M5C1Zz/Jh1pT4p9ObOi85S
	iXgqXEyXz/
X-Received: by 2002:a05:701a:ccda:20b0:1b5:9075:232d with SMTP id a92af1059eb24-1b590752372mr10136168c88.29.1795961585423;
        Sun, 29 Nov 2026 06:13:05 -0800 (PST)
X-Received: by 2002:a05:701a:ccda:20b0:1b5:9075:232d with SMTP id a92af1059eb24-1b590752372mr10136142c88.29.1795961584919;
        Sun, 29 Nov 2026 06:13:04 -0800 (PST)
Received: from [192.168.1.102] ([157.48.135.242])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm64625130c88.4.2026.11.29.06.12.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:13:04 -0800 (PST)
Message-ID: <d0e717d6-d315-4ca9-af1c-1e7f8309b4c7@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:42:54 +0530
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
Subject: Re: [PATCH v2 4/7] thermal: qcom: qcom-spmi-adc-tm5-gen3: Add support
 for QCOM PMIC5 Gen4 ADC
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-4-94d0e1fd6847@oss.qualcomm.com>
 <20261121210747.0ab59a9f@jic23-hlaptop>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261121210747.0ab59a9f@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YdAaXzERQem-9TV7j5hJHrwpR5g9mrs2
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0c32f2 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=nc1psVOndk8T/X+6wm4l9g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0zkqlJ-050QcqRmRxHIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: YdAaXzERQem-9TV7j5hJHrwpR5g9mrs2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfXyyK4pBRb/Jpb
 eFHoLSU6veaDfph+uRcN8cywkgwh+ZXmUYqfUHyxPzzgU7E9uaopOWJJoJR3LWuM8eUBMqGAQzh
 XeyXylUdYJM0rc0iMPRgMuSZtsVE/86j+UUxLwoS8gTXThwpVlj+esft657MAtUI/CATkKxE0wQ
 HDLYDs+BBcfv5ju7obHWzV5nyyfVx4EwipgkqRxVTuXBelQKCXUiRNDxmX2eyKkiOaSsOUNDa0n
 8tE6AzcThPAXfNCwNAZQnZEc8riZW8sUhh4IoN1dJ4x8A6lsljHZwl+B4kvYbET+FOwjAKOU0r0
 QHCeuYYbyO1pzIiAamVE/ssYsqPiJJYFIKTfD0vbvUtVhFt5X0AlAklih13AoYwdGguQGMVdC9b
 XpZyRIX9OMsNH31/9VdUk17pjBvPvIKzHe8C9PvpzSWqFRYxJUG9Px33CVw64xbowyQIS0C4BXH
 iUTh48ZAe4IcwB05Zhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX369skdbvep1h
 tfOvZ4cWyaMtwXxP5naQmGmcofJx48cv0xrhzwR5Lbb3qPzVivuXlK5xyuiqR1ZkcbdOvjZAH6x
 arbsDtaAG7dPDbEMeoo8JTZwuMj/fAI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290056

Hi Jonathan,

On 11/22/2026 2:37 AM, Jonathan Cameron wrote:
> On Fri, 20 Nov 2026 14:49:44 +0530
> Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:
> 
>> PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made
>> for improved performance, mostly at the hardware level.
>>
>> One significant software change is that ratiometric conversion resolution
>> has been increased from 14 bits to 16 bits. Add a reverse scaling function
>> for Gen4 ADC thermistor channels.
>>
>> In the latest PMIC arbiter version (v8), there can be up to 4 buses
>> under the PMIC arbiter and 32 PMICs under each bus. In order to
>> support communication between ADC on the master PMIC and ADCs on any
>> of the other PMICs, a field of width 2 bits is added for bus index
>> and the bits for SID are extended from 4 to 5 bits, in the SID
>> register. Add support for this.
>>
>> Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
>> Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
>> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
>> ---
>>  drivers/iio/adc/qcom-vadc-common.c            | 11 +++++++++++
>>  drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c | 19 ++++++++++++++-----
>>  include/linux/iio/adc/qcom-vadc-common.h      |  2 ++
>>  3 files changed, 27 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
>> index 5c4052f6f24f..779c2a66a858 100644
>> --- a/drivers/iio/adc/qcom-vadc-common.c
>> +++ b/drivers/iio/adc/qcom-vadc-common.c
>> @@ -718,6 +718,17 @@ u16 qcom_adc_tm5_gen2_temp_res_scale(int temp)
>>  }
>>  EXPORT_SYMBOL(qcom_adc_tm5_gen2_temp_res_scale);
>>  
>> +u16 qcom_adc_tm5_gen4_temp_res_scale(int temp)
>> +{
>> +	s64 resistance;
>> +
>> +	resistance = qcom_vadc_map_temp_voltage(adcmap7_100k,
>> +						ARRAY_SIZE(adcmap7_100k), temp);
>> +
>> +	return div64_s64(resistance * RATIO_MAX_ADC5_GEN4, resistance + R_PU_100K);
> 
> If you were keeping this (See below) I'd have a helper that does the maths
> called by both the gen2 and gen4 versions. I think it just has that multiplier
> different.

With the changes in struct adc5_data I mentioned in the patch 3 thread,
we can eliminate this function, reusing the existing qcom_adc_tm5_gen2_temp_res_scale
with an additional input argument.

> 
>> +}
>> +EXPORT_SYMBOL(qcom_adc_tm5_gen4_temp_res_scale);
>> +
>>  int qcom_adc5_hw_scale(enum vadc_scale_fn_type scaletype,
>>  		    unsigned int prescale_ratio,
>>  		    const struct adc5_data *data,
>> diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
>> index 910b241fa94d..aeaf13f4fc66 100644
>> --- a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
>> +++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
>> @@ -207,15 +207,23 @@ static int adc_tm5_gen3_disable_channel(struct adc_tm5_gen3_channel_props *prop)
>>  			       ADC5_GEN3_CONV_REQ, &val, sizeof(val));
>>  }
>>  
>> +typedef u16 (*temp_res_scale)(int temp);
>> +
>>  static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
>>  				  int low_temp, int high_temp)
>>  {
>>  	struct adc_tm5_gen3_chip *adc_tm5 = prop->chip;
>>  	u8 buf[ADC_TM5_GEN3_CONFIG_REGS];
>> +	temp_res_scale tm_scal_fn;
>>  	u8 conv_req;
>>  	u16 adc_code;
>>  	int ret;
>>  
>> +	if (prop->common_props.generation == ADC5_GEN4)
>> +		tm_scal_fn = qcom_adc_tm5_gen4_temp_res_scale;
>> +	else
>> +		tm_scal_fn = qcom_adc_tm5_gen2_temp_res_scale;
> 
> A little messy patch ordering wise, but I think those should
> be function pointers in common_props.data and set in the adc
> driver (where it currently sets generation).
> 
> That will put all the information in one place rather
> than a mix of data and stuff patched in the code in various
> other places.
> 
> For anyone not reading review of previous patch, I want that
> generation value to go away.
> 
> However, the two callbacks differ (I think) in only one value.
> Just put that value in the data instead of having two callbacks
> and add a parameter to the function to pass it in.

With the change in struct adc5_data, we can differentiate Gen3
and Gen4 based on the new raw code field added, and that same value
can also be passed as a parameter to qcom_adc_tm5_gen2_temp_res_scale()
as you mentioned here.

Thanks,
Jishnu

> 
>> +
>>  	ret = adc5_gen3_poll_wait_hs(adc_tm5->dev_data, prop->sdam_index);
>>  	if (ret < 0)
>>  		return ret;
>> @@ -225,8 +233,9 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
>>  	if (ret < 0)
>>  		return ret;
>>  
