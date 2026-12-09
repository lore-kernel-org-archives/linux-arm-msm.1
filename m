Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799721;
	b=YVFmYd5MeGRYRmX3J0/wDrjLxrp1bIzzz8sISmz9SS4Rvnss3MmrbZkzFKc8kdVbMfqu
	 xFG6pI0bdHdoCAg1CLSxlmTSWbZquNfl51ZH7VRuqRUYmNkHkst6gfL7An7MXm7dfrlRN
	 VNPuDfJRYgDfWwRThTPfD/d2VGkgcniuvEcjWuBbSQ1MmRaN5fUvz4/Vj1gGViP7POWnx
	 A0ZfBuZb9q4My6WkxNwr89lk2dLmRTw72qt8kRlFYLggftarMldED00Bl6sEs32qUyyTE
	 Pt+DRbUZt1++CSImPLzbpKMTi9QL6XaO6HMjzrzx8Yn9+llHBoJD6i8LS33sHSzKlKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
	b=m++a4IaZIrJF8mJHjeTSiO9v0mohmbtyuNceT/E8scao4pGEfxfmRXB+J9L7mlQKdOZq
	 /om6PsYIwaayV+qz4NFUClR5JHcVuhu1OSQZtqIuHXdq1LMKU8ODDjdjaQic254bQehLY
	 bryX5ZsjvZP0HcegWMTf7w54p+TwxPCM+9HYN7oIQLWY9U8yZ7w0lt5U8yDQXYq1Pa1Sb
	 EbGUZJcXHVygkDqm30s3G3cK6KE+dZ3QcuT0Q/poYLXCaRf/EoISo3i+ezqot8ZLXmMZw
	 nE0Euro6drldLtHQyCszL+uyJtd33OC9hXXaFrwfkgZ1+TcUmpmxpKPLbfsa0terBSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61B9606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61B9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YBQBbCwY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YTxClfdj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94LibM1910757
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:02:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=; b=YBQBbCwYrLLWgMtV
	qn8BafYO4ehVlUdF/KmXdKKblXi2AXbZvFXvNxGtZwOffJ5qjLnAI9DQ0TjuhL4J
	qWgSFXvGXD+S0pTB8b9dsFApitp1GUKJvyhaXnux7Y+Vt/DvSlT76uxLti3ZTllC
	+acBSk+dpJuemagZ5usYoC3kXZnCJwKcDTAUryEU+zJt+zjnYnZANkPML4zYyvBO
	46p0QPIlzoJA3Gu/Qty5TxRQPRHswzBWBuJNNl7KRI+7kIW7q4dnvD2+QiYJy/Dd
	tbMTf+spLLElAWJl+c3/2jqMeIT+3ImCi3EWQ8pI05X7W9cjsVk8aKdcWfJhNXq6
	FfZ+4A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf223ma-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:01:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f14314e32eso5115905ad.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799719; x=1797404519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=YTxClfdj7bt9EyAfN6kJqGjoxcCE7MtHBnXbyz2EMru8c2aO0L6CIMQNDczRTTF80j
         gAQVqor5BXbRRxlzlDNa9pmR/KbnWnVT0rtIwHlH7mGzUU800iENVTawLvA+mi3qDMhX
         6K6/QZ04goW3o/RNmIpxRVQb9qJ6sqYoZHe6OhHHGlYeKoBvKfPxCcuM0KmPxuhkVPRr
         C+8wr4y7oJtArUm69aTwlt5D53CM/7+hYC29TS1rXcKa5Yy1BOinZnu7jKyIrnwGWN2f
         OsuhuOsQY7dgRYmngRBYu8/ly7mmcd3aTco1+fggEfko92xda7bk+RaQ2DkUzsvPC7N2
         F5DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799719; x=1797404519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0GCnYgfSP7ZQRxHzsDixNejCkMaaoAffNvwXQ7C1d6o=;
        b=I6AUftqOmyZc81SIU/t4n6h3uPHPxvblkSaAwInjobRA2ETnVXLaiyeak6B05n+vsL
         KZ/dW3vlrkpI5Hod1DzY//C7x9E3ob44t1gVs8ZpawYrjv/kQe5gNyYWb3XOUPINBup2
         37hm/B+ZbwFM2oyrM4j3yQogjePI3i9e5hCLI6mpdfCcnX6NlZRBg8i/XyTfC9MbQ06P
         9GrJrEC6Q7IPthX3R0giUd3BYwhYMgUaRmRzuOR7KqJps2MX9LMUNndTV9XbHK674Gat
         832lm/HVbEG4f5lGfHi1TaLBd4XWW2ptnYnCaduNPHamhSAyp7IU/JXouAcIprrmyLSk
         cN/w==
X-Forwarded-Encrypted: i=1; AL+hErEzvDjAW459Ph85vYELaTzLIaXILyyitIxJcKv/LbIMS+m5c0WV2O6hOn4m8yTfuH5KgNzIWYcWyHrJnj0N@vger.kernel.org
X-Gm-Message-State: AB4q+uGqm7OJg7/Iy2oJpiDDPaRhNt95Lk6MI7mKnwh+C7RcmyJbUUzb
	BwMcT9B8zDnaZdmKll4YirErMeDUg5QIqcvLt1YKBxuCkjEXWWbbdC7CfSmsJUft0H0ljm41q0L
	17hth/5qVNNkVm3B7vZsM7nrjcYF5o4efHD+5ypNcZ5TPwEN9euNe4ZZP8gI6n+jSeApE
X-Gm-Gg: AZFdTZfOiJGtChxc0EOSFJAoLH7CxqMM913B7bnutA6ev1EUaciynlecRbaXTqil72h
	JZBdHPBCJs00Kln6OugNytVaJ5SrkcC2mzU/hNldflteQUX/n5mZsjRBe085qGjN8GOhZBicfar
	OdDgFIBfjHXbIwKAf26sOcsaKN6vXPbo4ePeIyXRAIciNDvywocvqI8fYUniwnVIUnOzAdpSwBR
	bKGHOFpWEkt4Ga9JXvVWyF8ApV7tT9PCDYEMZLNV1Dl3v6ew59ogNVmOx1LrmMjaLlEuE/gTJDD
	efNWHp0rxtlCnCNZWWaZLrUtWuaG9dKAxasa5SkuLDKUuvKN9jB6VEmaCayQTCW7V3rup15JQP3
	okiU0hL4BGRvKsXQSqC4w7eqKYeVBCrkv0xvn1DUPmqjd9LnzCn/ptG7BvOsXAHQ+hCzQpW3yol
	mD
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790665ad.24.1796799719008;
        Tue, 08 Dec 2026 23:01:59 -0800 (PST)
X-Received: by 2002:a17:903:4b2b:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f42c43d243mr18790195ad.24.1796799718477;
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Received: from [192.168.1.113] ([70.95.17.228])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331c72sm9721345ad.4.2026.12.08.23.01.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:01:58 -0800 (PST)
Message-ID: <729f979d-668f-4a50-9794-cfcc8301e6a7@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 23:01:55 -0800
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
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new
 csiphy_stream_on()
To: geocausa@gmail.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        bod@kernel.org, vladimir.zapolskiy@linaro.org,
        loic.poulain@oss.qualcomm.com, mchehab@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com,
        jigarkumar.zala@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        bryan.odonoghue@linaro.org, linux-media@vger.kernel.org,
        krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org,
        konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com>
 <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
 <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Language: en-US
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
In-Reply-To: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ph4xa9nFpQIrHRG77sNcyrarUQs1Rc8o
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18fce7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=7xfVe4b1fJH0z6AxzcO0TA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=q8_Xy4whjInirc0r5gQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: ph4xa9nFpQIrHRG77sNcyrarUQs1Rc8o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX/ICG026Tuo4P
 +EWjtP0JqZm6XCXfoG/HfqRDIWHkydNaxTjmfz7rBHV6XkjiMmXFj5jbIK6HF5AoPwUmWBagGOH
 4acZZT1jmTOPGVfZefaLvGDnqhf2JaYjU4DWbRqqwtgg02aruRIuzV1m1c8XiAhpy2DW0MY3M6G
 NDR20y41Fxj4mVlqz1lO6NgN7ixbM8/AxgYVUQLtPhjIauA5RRfgZsibQoW9DBc9qKbEhKcSfW2
 OtqhMhlRiAKVVAugotF/kpHyxbb9NlMUUOB44te9e94bdLIy3pKouoUWvBdLcy+klO9nbuv/vDW
 q6Dbwp4MxF7HegaJ+nBna/PkSbAG+/4spEQpSRGExH3R2J+jcxngYaUdK0qqHxvPHJyBXZyxaDc
 gblHxAKuKAP/PHH+US5gCWmILXPHjuYDZIjI3XuW2AWMAZJsnvz8MCAYnG/Uv9Z89JJrkpyD+mS
 tW1wJq07dBSnViDt09w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX7axhiiTOB9NR
 1Xk4m+zc1VpxXlyGULCxAMMZgBMYrcRg38dOjraKQL+kDLNRoswW+zOC8zZJc0XGxeS1qBZhpBN
 OfGKpFyOwPNOlKjuWYEGtLpu+aLoYbo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024

Hi George,

The next version of the patch will be uploaded soon.
We are awaiting reviews for architectural changes.

Best Regards,
Anusha

On 12/8/2026 1:28 PM, geocausa@gmail.com wrote:
> Hi Anusha,
> 
> Thanks for taking a look at the C-PHY fixes in October. Is there a
> current revision of the series you'd like me to test on the Snapdragon
> Surface Pro 11 (X1E80100)?
> 
> In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
> CSID-680 selected C-PHY, and the rear OV13858 still captured over
> D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
> to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
> live register trace agreed on that rate, and capture worked with
> those values on Linux.
> 
> If you point me at the revision and its base, I can retest the front
> camera and check that rear capture still works.
> 
> Thanks,
> George
> 
> On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
> <anusha.nandi@oss.qualcomm.com> wrote:
>> Hi George,
>>
>> Thank you for bringing this up. This will be rectified in the next series.
>> Overlooked this.
>>
>> Regards,
>> Anusha
>>
>> On 10/17/2026 3:48 AM, George Neacsu wrote:
>>> Hi Anusha,
>>>
>>> One units issue showed up while testing this on X1E80100.
>>>
>>> camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
>>> frequency. The media documentation defines link frequency as the bus
>>> frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
>>> also has the factor of two that makes the C-PHY symbol rate twice the
>>> V4L2 link frequency.
>>>
>>> For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
>>> for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
>>> mode programming was also observed live under KD on this machine.
>>> camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
>>> frequency.
>>>
>>> phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
>>> rate, so passing link_freq directly here fills hs_clk_rate with
>>> 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
>>>
>>>     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
>>>                                                 num_lanes, cphy_cfg);
>>>
>>> I instrumented that path on X1E and get link=1200000000 Hz and
>>> symbol=2400000000 sym/s. Capture succeeds with those values.
>>>
>>> The qcom provider then needs to keep those units distinct too; I have a
>>> separate comment on that patch.
>>>
>>> Thanks,
>>> George

