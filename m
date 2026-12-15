Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344219;
	b=DChg+7flC5MbMmvVO+J2hJDtoN9MW6iLGrSd0bERbUKsjiccNEOU5gkpJRCePXZE2XUx
	 gCHYvgpgyaeHe3LhVpg2siP35PYoGao8VBftYuAcu0+u+RJYma+YKQf6CpKI3z42hHrqF
	 H5InIygRpQ8/K/68OT1bO0Irml8qlkd0/vYlfVxvPKSkwBnm1QIXjx1HkxkBG9cL+ofv1
	 brQ6x+3Fi+ss9iDuiL3cVHfvF2rnW+kBvkxHBbH4BdLDFe3S5ZJElKDNh0SVyti6kXFdo
	 oDd/svyWRdxcbSQ2lhDz/9NWSrWB2h9XNuO9o3YC3jv+PW9d3CijXPFV4KxL5zeODZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344219;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M1c7UN/hnrJQA3vzEEXJ/3IfcXUFghqwE5EHhybxEPA=;
	b=HL8zrlyrXx1hKpSVClVdSwxHMkCTvOb28Bz16hXocD6H3IljMkz0o2rIQMLW44TLpiYx
	 dXJgCzlL7K3uD49NPBuXY9yNcelQDjN6dncZewEDjeyVsT2ftMv+IKkkvsuVpL5Pz034s
	 LLCVQF3VKyzDsRqkfPjHaclnX00fiKPGYG9OdLI8E+rHClabeOEP6IFay5Xd77qJl8uqt
	 DF7R2QdkE+FrgMZLdjVfxcGtPAmbGi4ujjDziZj5pEYP1TpzK3sDMUhQ3ZOOaoVwdyGeG
	 BTzWcB6Y6NmZ5vn1wpTwiweA21NJw6QSvhP0H8BeMuNsBw/J8E9lqPVjdsvUMKjbyqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EJwlh5L1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYgkpcSD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4FD606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EJwlh5L1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eYgkpcSD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18tM1238285
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M1c7UN/hnrJQA3vzEEXJ/3IfcXUFghqwE5EHhybxEPA=; b=EJwlh5L1R1eRvImf
	JdKfLYJ1fwWEp6+ir5kuR4w6Okovya+HdEEgkSRw2vV9LmoIrhSeRJhrh27Q+tCA
	InTEhbjLihQITcR8QpLzFxm/Nl0sM99R6GAP3ne1AEUof2Jo68VBoQZMVoG+El7z
	iT1/1oZiodAXJMrsKD9lJgiIzJaVz19Tp2xShL5RWpNOWoIxNLEkM63WIIhGGS/N
	dI+MCZ99HNhxVl6uzm9oh7/EDhiPnaCUolRzzfLRnfJHbUp+UtB2rbgazoDmSxWY
	4FZZDKaU34hD0FeD5UCBrWwugxcCRDbqw+nlctu5L90P5iLbky6grnrVGIq3ELEB
	8NOkmQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjahn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:16:57 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e052d513b9so687362b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797344216; x=1797949016; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1c7UN/hnrJQA3vzEEXJ/3IfcXUFghqwE5EHhybxEPA=;
        b=eYgkpcSD6neI0+z+ySUCA/Sw4pH/TteXAZ2+dpdP8PpnJJToZr6YS0TvaQ4uJJspWk
         pQPFDVdljs/4GUg6ah5lfGCDdwX5vwmD9Pklkj8EtrS0oTZaHzWmScrqA42dJbNCx6VK
         OfYp36t+kSsDU9pbkE9s5ESXXbxn1CZ07l7QtDQiB2fA2hf1JMDQxYGWFUconqC9MUyO
         5eA2tw+QHJ3snS38nHIskXKRAQcKT96V/utKH/TUplmyUUzH4bpoB0omgaQBk9mpa5FT
         Qmgi1K9cQMebiaCZodRnWwgh22Tv31AaRpNo6sv8Vr6ATpRaihFFGrz3JqNIdB/r3QHR
         UZcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344216; x=1797949016;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M1c7UN/hnrJQA3vzEEXJ/3IfcXUFghqwE5EHhybxEPA=;
        b=FlQL42/aCTFY3T1w3JKQDp/u/i6y+RkgEieHktJM/xLnJy8BgN4Cjza/ww9ykz3Ebi
         r6fDgoA1406/8fG1VLOgkCED7cdL/w3x69RdJ71B84cueQG9G5jvqmyOYd7rA1SL6aik
         M2KzC5rNnrrYyE85Aa5GQ5iXANw4/PbeUZulo3DQhEe19CwWHEL81D80dtEZl8d1F3Ny
         Gj72vl8dnhou4ik2CtR/VLyDt5nhESnrBhS0uQlcsae9xvYiERb6+/kszZb7v8J3lUBr
         cT9LuoBNp2bFD8eobMf2Qxev2JPZ6JTeVgybyKHTK7sqQUf34+b62DW0ivBGXYqN6Upa
         TXPQ==
X-Forwarded-Encrypted: i=1; AL+hErH8f35VuC/sZunsnd7dGVSkeHLXIf58/n2x71G9i0dDraTJ6G8nHf6eTJpEi7Oq99dmQn7ADZGSMeFRucKu@vger.kernel.org
X-Gm-Message-State: AB4q+uHnaRIRKAtgAI2n1bUg1PLBMfb3oi4FDHR/noQAoTsg8ODTKgub
	xZ51RIR2Cu+/HzUR5n2/gtpd4/BIQgzVkYeUg2ThBy585HcqnPOl0TMM9jTQqC5DRJcXRVLRTcv
	/ArXbTxyWSu2/I6SEcab6wP4Jz+J6wE81SPtk3RG1/Ric3iqZhttDhQB6c3KV6KCImhZQ
X-Gm-Gg: AZFdTZc4ed1XTHkXPPmMe6Nnr36Ldq0Kn14wubriCJEIecOZYpOEYGcvJdAaMSInbQa
	cjopShsdOQzjL85kPDpmLm6fVxJYAgNfNlxAZkeCm5h2pkKSBKn6tVFVHEN8nU1TVKngqxWqdnN
	9RGkvvQUU/szBfR8/XrzvNrIH5TTynVpbXv7DT8Wml/vTq8V17x1OJImnYVAQL1ffOuQp23KeDs
	BB6ELgqeoGVmY7ain90hWNnUAmwB56K2owx06rgcdfO8FOvrUZlp5Dj2+82h19aY7lE5B+bAT0r
	rTnYl5STp9MFZ/TA7YIU9ehRpK+tHCvYQAMCG381Wtnv6WZh8dyvk9jyzRc9VnwSc66GL1f67aq
	R/ciU1ANxb1INPRHpOB2sfddAEmmFNxJJqbzBomATaH5j92K1AC94X8EDadlsZLyqovCdQ9jagX
	fB
X-Received: by 2002:a05:6a00:340c:b0:8e2:1ff5:1314 with SMTP id d2e1a72fcca58-8e9e9fe25e2mr7810861b3a.28.1797344216057;
        Tue, 15 Dec 2026 06:16:56 -0800 (PST)
X-Received: by 2002:a05:6a00:340c:b0:8e2:1ff5:1314 with SMTP id d2e1a72fcca58-8e9e9fe25e2mr7810827b3a.28.1797344215474;
        Tue, 15 Dec 2026 06:16:55 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm516907b3a.9.2026.12.15.06.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:16:55 -0800 (PST)
Message-ID: <612231c3-3640-4bb3-8831-1a98a460447e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:46:48 +0530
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
Subject: Re: [PATCH v6 3/3] media: qcom: camss: Add support for Hawi
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-3-6a30cc09a064@oss.qualcomm.com>
 <484b9219-da7c-4808-a543-1457dc84b4ad@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <484b9219-da7c-4808-a543-1457dc84b4ad@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KEkZcdpcAPOWMtle1TLi_BP-q6il4S8r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX2YiPC+s8n1lq
 bLOfH8xJjaRJ1dKR0V0jwvPxm0Edcc8DNqP++JOJWE3LK/xioXEMj3owjEOhbDckLXc2ki/H+qq
 pMTeF6EeE/iefYvDdjT5DYJI9XPdLCZONU46zqUPimaMHmZpv1zxQMhhD+wy6QwuzR7tZkuJ0C9
 iHFDC1MybnQdrl6anTU3Oim3AydaXyE17bycY66pzHFb07EvZWyq0kJOb/jyzeRsflsNAjxxe46
 aJkCUyvUfDVTZjXgFzdzkIolthAdpsJU4GOH55D9SRnyzH1aT9jOY9999yZsMBDRloqBsNzcPRZ
 7TgidWfw2gD61gryvogrVve87/wbWwBqPOR8ud5JBWjMRoe/TXphG/9VCJp0Nc+EgzvafhX10Q2
 hg2wo1yMdZjVuqunsjCQPChtCvA767ezqO3KG3AmxQY5VDH6FGtbVpUgN+y3SPm6Hn1j/jJXK0K
 OgLa4E76pR9OLGTH/dg==
X-Proofpoint-ORIG-GUID: KEkZcdpcAPOWMtle1TLi_BP-q6il4S8r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NiBTYWx0ZWRfX7QgOsIQgoWXG
 qEUpeXwd0k240CPsbvXAIOED4syKOmSMe0a+7tZxLa8QtA+9JFoZ5K1MRZEDSlMXgEFKYfN1ZmY
 lTTeuJmju/Sf6fCBXjLdyBsY2uplTo8=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b214bd9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tTyydk7Zz_FBNzDmDagA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150056

Hi Vijay,

On 08-12-2026 09:00, Vijay Kumar Tumati wrote:
> 
> 
> On 12/3/2026 12:17 AM, Nihal Kumar Gupta wrote:
>> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>>
>> Add CAMSS support for the Hawi SoC. The CSIPHY resource table is reused
>> from Kaanapali and the TPG table from X1E80100.
>>
>> Hawi calls its front-end blocks TFEs (Thin Front Ends), but the VFE 1190
>> driver keeps the VFE naming for consistency. The common CPAS clocks are
>> managed as PM clocks of the CAMSS resources rather than per-VFE clocks.
>>
>> CSID 1190 splits RUP and AUP updates into separate registers committed
>> through a SET register, so the driver provides separate reg_update and
>> addr_update operations, and VFE 1190 wires up addr_update. The SOF and
>> EOF INFO bits are also defined.
>>
>> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
>> Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
>> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/camss/Makefile         |   2 +
>>   .../media/platform/qcom/camss/camss-csid-1190.c    | 417 +++++++++++++++++++++
>>   drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
>>   drivers/media/platform/qcom/camss/camss-vfe-1190.c | 217 +++++++++++
>>   drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
>>   drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
>>   drivers/media/platform/qcom/camss/camss.c          | 233 ++++++++++++
>>   drivers/media/platform/qcom/camss/camss.h          |   1 +
>>   8 files changed, 873 insertions(+)
>>
>> diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
>> index 42a14e8fe1b7f28ba5ffcbe59769093b08db4d6b..e48df14933fa0e2b1910de5e68bec0b5c57dd1b2 100644
>> --- a/drivers/media/platform/qcom/camss/Makefile
>> +++ b/drivers/media/platform/qcom/camss/Makefile
>> @@ -9,6 +9,7 @@ qcom-camss-objs += \
>>           camss-csid-340.o \
>>           camss-csid-680.o \
>>           camss-csid-1080.o \
>> +        camss-csid-1190.o \
>>           camss-csid-gen2.o \
>>           camss-csid-gen3.o \
>>           camss-csiphy.o \
>> @@ -27,6 +28,7 @@ qcom-camss-objs += \
>>           camss-vfe-480.o \
>>           camss-vfe-680.o \
>>           camss-vfe-1080.o \
>> +        camss-vfe-1190.o \
>>           camss-vfe-gen1.o \
>>           camss-vfe-gen3.o \
>>           camss-vfe-vbif.o \

...
>>   +static const struct camss_subdev_resources vfe_res_hawi[] = {
>> +    /* VFE0 - TFE Full */
>> +    {
>> +        .clock = { "vfe0_fast_ahb", "vfe0", "cpas_vfe0",
>> +               "camnoc_rt_axi", "camnoc_nrt_axi", "qdss_debug_xo",
>> +               "cpas_mnoc_hf", "cpas_mnoc_sf" },
>> +        .clock_rate = { { 0 },
>> +                { 238200000, 397000000, 440000000, 480000000,
>> +                  630000000, 750000000, 833000000 },
>> +                { 0 },
>> +                { 171428571, 240000000, 300000000, 400000000,
>> +                  480000000, 600000000 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 } },
>> +        .reg = { "vfe0" },
>> +        .interrupt = { "vfe0" },
>> +        .vfe = {
>> +            .line_num = 3,
>> +            .has_pd = true,
>> +            .pd_name = "ife0",
>> +            .hw_ops = &vfe_ops_1190,
>> +            .formats_rdi = &vfe_formats_rdi_845,
>> +            .formats_pix = &vfe_formats_pix_845
>> +        }
>> +    },
>> +    /* VFE1 - TFE Full */
>> +    {
>> +        .clock = { "vfe1_fast_ahb", "vfe1", "cpas_vfe1",
>> +               "camnoc_rt_axi", "camnoc_nrt_axi", "qdss_debug_xo",
>> +               "cpas_mnoc_hf", "cpas_mnoc_sf" },
>> +        .clock_rate = { { 0 },
>> +                { 238200000, 397000000, 440000000, 480000000,
>> +                  630000000, 750000000, 833000000 },
>> +                { 0 },
>> +                { 171428571, 240000000, 300000000, 400000000,
>> +                  480000000, 600000000 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 } },
>> +        .reg = { "vfe1" },
>> +        .interrupt = { "vfe1" },
>> +        .vfe = {
>> +            .line_num = 3,
>> +            .has_pd = true,
>> +            .pd_name = "ife1",
>> +            .hw_ops = &vfe_ops_1190,
>> +            .formats_rdi = &vfe_formats_rdi_845,
>> +            .formats_pix = &vfe_formats_pix_845
>> +        }
>> +    },
>> +    /* VFE2 - TFE Full */
>> +    {
>> +        .clock = { "vfe2_fast_ahb", "vfe2", "cpas_vfe2",
>> +               "camnoc_rt_axi", "camnoc_nrt_axi", "qdss_debug_xo",
>> +               "cpas_mnoc_hf", "cpas_mnoc_sf" },
>> +        .clock_rate = { { 0 },
>> +                { 238200000, 397000000, 440000000, 480000000,
>> +                  630000000, 750000000, 833000000 },
>> +                { 0 },
>> +                { 171428571, 240000000, 300000000, 400000000,
>> +                  480000000, 600000000 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 } },
>> +        .reg = { "vfe2" },
>> +        .interrupt = { "vfe2" },
>> +        .vfe = {
>> +            .line_num = 3,
>> +            .has_pd = true,
>> +            .pd_name = "ife2",
>> +            .hw_ops = &vfe_ops_1190,
>> +            .formats_rdi = &vfe_formats_rdi_845,
>> +            .formats_pix = &vfe_formats_pix_845
>> +        }
>> +    },
>> +    /* VFE3 - IFE Lite */
>> +    {
>> +        .clock = { "vfe_lite_ahb", "vfe_lite", "cpas_vfe_lite",
>> +               "camnoc_rt_axi", "camnoc_nrt_axi", "qdss_debug_xo",
>> +               "cpas_mnoc_hf", "cpas_mnoc_sf" },
>> +        .clock_rate = { { 0 },
>> +                { 200000000, 400000000, 480000000 },
>> +                { 0 },
>> +                { 171428571, 240000000, 300000000, 400000000,
>> +                  480000000, 600000000 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 } },
>> +        .reg = { "vfe_lite0" },
>> +        .interrupt = { "vfe_lite0" },
>> +        .vfe = {
>> +            .line_num = 3,
>> +            .is_lite = true,
>> +            .hw_ops = &vfe_ops_1190,
>> +            .formats_rdi = &vfe_formats_rdi_845,
>> +            .formats_pix = &vfe_formats_pix_845
>> +        }
>> +    },
>> +    /* VFE4 - IFE Lite */
>> +    {
>> +        .clock = { "vfe_lite_ahb", "vfe_lite", "cpas_vfe_lite",
>> +               "camnoc_rt_axi", "camnoc_nrt_axi", "qdss_debug_xo",
>> +               "cpas_mnoc_hf", "cpas_mnoc_sf" },
>> +        .clock_rate = { { 0 },
>> +                { 200000000, 400000000, 480000000 },
>> +                { 0 },
>> +                { 171428571, 240000000, 300000000, 400000000,
>> +                  480000000, 600000000 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 },
>> +                { 0 } },
>> +        .reg = { "vfe_lite1" },
>> +        .interrupt = { "vfe_lite1" },
>> +        .vfe = {
>> +            .line_num = 3,
>> +            .is_lite = true,
>> +            .hw_ops = &vfe_ops_1190,
>> +            .formats_rdi = &vfe_formats_rdi_845,
>> +            .formats_pix = &vfe_formats_pix_845
>> +        }
>> +    },
>> +};
>> +
>> +static const struct camss_subdev_resources csid_res_hawi[] = {
>> +    /* CSID0 */
>> +    {
>> +        .clock = { "csid", "csiphy_rx" },
>> +        .clock_rate = { { 200000000, 300000000, 480000000 },
>> +                { 200000000, 300000000, 480000000 } },
> Just realized in a different context, we don't seem to be really scaling this clock in camss-csid.c. It only does for specific clock names ("csi0"–"csi3").
> Also, once we fix that, we may need to handle the shared nature of the CSID clock using the changes similar to what have been done in
> https://lore.kernel.org/all/20261028132403.3505037-5-atanas.filipov@oss.qualcomm.com/
> This is a pre-existing issue on other chipsets with the "csid" clock name, not introduced here. Not blocking, but worth a follow-up fix.

Patch 2 already covers this for Hawi.

The CSID clocks are matched as link-rate dependent clocks: the core clock via
the "csid" suffix and the RX clock via the "phy_rx" suffix. Both go through
csid_match_scaled_clock_name().

The shared-clock case follows Atanas' VFE clock model: CSID votes a minimum
rate with clk_set_rate_range() and drops it with clk_drop_range(), so a later
CSID user cannot lower the shared clock under an active one.

>> +        .reg = { "csid0" },
>> +        .interrupt = { "csid0" },
>> +        .csid = {
>> +            .id = 0,
>> +            .parent_dev_ops = &vfe_parent_dev_ops,
>> +            .hw_ops = &csid_ops_1190,
>> +            .formats = &csid_formats_gen2
>> +        }
>> +    },
>> +    /* CSID1 */
>> +    {
>> +        .clock = { "csid", "csiphy_rx" },
>> +        .clock_rate = { { 200000000, 300000000, 480000000 },
>> +                { 200000000, 300000000, 480000000 } },
>> +        .reg = { "csid1" },
>> +        .interrupt = { "csid1" },
>> +        .csid = {
>> +            .id = 1,
>> +            .parent_dev_ops = &vfe_parent_dev_ops,
>> +            .hw_ops = &csid_ops_1190,
>> +            .formats = &csid_formats_gen2
>> +        }
>> +    },
>> +    /* CSID2 */
>> +    {
>> +        .clock = { "csid", "csiphy_rx" },
>> +        .clock_rate = { { 200000000, 300000000, 480000000 },
>> +                { 200000000, 300000000, 480000000 } },
>> +        .reg = { "csid2" },
>> +        .interrupt = { "csid2" },
>> +        .csid = {
>> +            .id = 2,
>> +            .parent_dev_ops = &vfe_parent_dev_ops,
>> +            .hw_ops = &csid_ops_1190,
>> +            .formats = &csid_formats_gen2
>> +        }
>> +    },
>> +    /* CSID_LITE0 */
>> +    {
>> +        .clock = { "vfe_lite_csid", "vfe_lite_cphy_rx" },
>> +        .clock_rate = { { 200000000, 300000000, 480000000 },
>> +                { 200000000, 300000000, 480000000 } },
>> +        .reg = { "csid_lite0" },
>> +        .interrupt = { "csid_lite0" },
>> +        .csid = {
>> +            .id = 3,
>> +            .is_lite = true,
>> +            .parent_dev_ops = &vfe_parent_dev_ops,
>> +            .hw_ops = &csid_ops_1190,
>> +            .formats = &csid_formats_gen2
>> +        }
>> +    },
>> +    /* CSID_LITE1 */
>> +    {
>> +        .clock = { "vfe_lite_csid", "vfe_lite_cphy_rx" },
>> +        .clock_rate = { { 200000000, 300000000, 480000000 },
>> +                { 200000000, 300000000, 480000000 } },
>> +        .reg = { "csid_lite1" },
>> +        .interrupt = { "csid_lite1" },
>> +        .csid = {
>> +            .id = 4,
>> +            .is_lite = true,
>> +            .parent_dev_ops = &vfe_parent_dev_ops,
>> +            .hw_ops = &csid_ops_1190,
>> +            .formats = &csid_formats_gen2
>> +        }
>> +    }
>> +};
>> +
>> +static const struct resources_icc icc_res_hawi[] = {
>> +    {
>> +        .name = "ahb",
>> +        .icc_bw_tbl.avg = 38400,
>> +        .icc_bw_tbl.peak = 76800,
>> +    },
>> +    {
>> +        .name = "hf_mnoc",
>> +        .icc_bw_tbl.avg = 2097152,
>> +        .icc_bw_tbl.peak = 2097152,
>> +    },
>> +};
>> +
>>   static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
>>       /* CSIPHY0 */
>>       {
>> @@ -6403,6 +6620,21 @@ static const struct camss_resources sm8650_resources = {
>>       .vfe_num = ARRAY_SIZE(vfe_res_sm8650),
>>   };
>>   +static const struct camss_resources hawi_resources = {
>> +    .version = CAMSS_HAWI,
>> +    .pd_name = "top",
>> +    .pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
>> +    .tpg_res = tpg_res_8775p,
>> +    .csid_res = csid_res_hawi,
>> +    .vfe_res = vfe_res_hawi,
>> +    .icc_res = icc_res_hawi,
>> +    .icc_path_num = ARRAY_SIZE(icc_res_hawi),
>> +    .csiphy_num = 6,
>> +    .tpg_num = ARRAY_SIZE(tpg_res_8775p),
>> +    .csid_num = ARRAY_SIZE(csid_res_hawi),
>> +    .vfe_num = ARRAY_SIZE(vfe_res_hawi),
>> +};
>> +
>>   static const struct camss_resources x1e80100_resources = {
>>       .version = CAMSS_X1E80100,
>>       .pd_name = "top",
>> @@ -6436,6 +6668,7 @@ static const struct camss_resources x1p42100_resources = {
>>   };
>>     static const struct of_device_id camss_dt_match[] = {
>> +    { .compatible = "qcom,hawi-camss", .data = &hawi_resources },
>>       { .compatible = "qcom,kaanapali-camss", .data = &kaanapali_resources },
>>       { .compatible = "qcom,msm8916-camss", .data = &msm8916_resources },
>>       { .compatible = "qcom,msm8939-camss", .data = &msm8939_resources },
>> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
>> index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..97373d6103d0a50fc435df2f53190bd8b4b8d31a 100644
>> --- a/drivers/media/platform/qcom/camss/camss.h
>> +++ b/drivers/media/platform/qcom/camss/camss.h
>> @@ -97,6 +97,7 @@ enum camss_version {
>>       CAMSS_8550,
>>       CAMSS_8650,
>>       CAMSS_8775P,
>> +    CAMSS_HAWI,
>>       CAMSS_KAANAPALI,
>>       CAMSS_X1E80100,
>>       CAMSS_X1P42100,
>>
> 
> Thanks,
> Vijay.

-- 
Regards,
Nihal Kumar Gupta

