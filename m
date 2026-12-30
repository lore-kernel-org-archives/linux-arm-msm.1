Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658999;
	b=ImuYBeskulur8yWHR+bYZDTnkO+pLSnlvpskFWKTeOEvTkzVnNRo1YR9SNLUHeKFiKcG
	 YuIY7cE1MeKkCdbeg7qhdRuKlXZipwij6Ip6Eq+dAuQApH1D/M5JU3nhrqYNkToxo/vMl
	 kfY94fYngTlDHbSNCDXDLJnkzQm9K5FvQCDvgrbdiDrCN3scVty964CA0qnvUfY/jOojk
	 O76b7G2FPzj8MGp/62kRqguqQd75IRh45KlqrGUS5GjuistXxK5wmvtkUXwytet6e2QKB
	 1GR3cbZjaRG4koaCRW9xuUkL8vKl6wg0OR8e+5YZQexgvgAR8VDZbMGAe9PwakhNIow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658999;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
	b=gq+4n1Y3beMgj6VEuYm+uLvm8zVzzd5xAqwso2qeWw8orACjRvo3RMfHgnv0mzJFCopL
	 COgUsTfBcHZxfWHkRd8h7P0nKuHIAR+OaQsN0mFon+Z8KiA4G8FGEE3UpTe6ko4l3GlnS
	 VOfd0VhLhAB46e7cAPzH8pAfOGzNQIzcb9Pj/NzwL/WBZ6OqJvnQHuCUK1ktB61B5ikla
	 7f8JZ+xYBrCqqMP3wV0HOfqdKnIytMks+KQVSdoJdUIWQGKt4GvWe8cOF0hG4o7t/bVx5
	 m87PJ9JXwP8edqawTdWInqosq4rj7AeexDWGCxHS4iPO/Q7D+fkEGyK+wcpvkoj3IKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNYxNgk6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32AC606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pqnabzko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gNYxNgk6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuAmF867510
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=; b=PqnabzkoISnAQbMQ
	ioVjAV0RKA4Yfsf0EonI40P01vZIZzuRXFQAjUzBLOsO81qPJKqoUnzcYnPZOY71
	x/rmxZKfYtqUeuNppun+ccF69eGj9aNVrXRW4UUOInjpJDkE5eI5+jjlYtVF0fOo
	71TWMt0zrirgCzxa9Fzr2dOn+6+9dzIFxIh2ltVUnoKBMug/WD6YHEPAjJ0cM2lF
	/2vB6XlpwQm6qUXgwDgciuTVBY+jUZOsKdnaTual+/F8JNTVqQovmjI/SXk61Omz
	eYKouf6nfKbX/OZbbq+40biODCFUnjwf2yNoWdcDkMBiNIyOOq1+BksLPGec51OJ
	ZkoRSA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6rsvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 19:29:58 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so6945961a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:29:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798658997; x=1799263797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
        b=gNYxNgk6mohlCSwe+Bls8paqnZTNeNTnEh7DjAgbeIrtFAf7cemQgw5WLkcjIyeC1n
         ssJg7LCluRbVNb1w/pdf0kikN37hiilZhZCci8Xe9MGUghtV+ya/FmGUIJVwrUiFgaa6
         4maoxkbDSEh5aGo388UzLIFUn5RGxe2z6aFFGLtICmhMuwpIXEybGcDYGXhR3l5pTUFZ
         35f+H3n4nfEXHN5OlJi8p6GCfUfYCGRTbi0lrXaxR0nW6eXznomUlsElLfjaukO9PpJO
         Xx2isRtMmjXQ50Vjp88zMcDDMtDX8J9xPwnCZyct4tgfPiwnLbIAGSRVK66YG0f1i/T7
         XYMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658997; x=1799263797;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1L78ROjVRR70GLnXTz/k317X65f/wgQLlIb76aB/Ck=;
        b=Vfsofkjw7XrRC3K5D7QTcIv0hJ2qtffit9FqiQ12W2lvxawdfLAVfV8XniUAF89FLF
         Ks1RC9+3atbbGG/716EBK3QVh80Oj/JstFzHWcWECLoFGZJpaXmQEqJ+wcUYZAflCnvh
         y3Mc7LZ3XeGV9rEtEpflkCk+T3tOqJKeFXC7i05808ZREd6dMo+2TmBAONzeFUILztzk
         p7xwCqH72Q5CLRzbp+RoX5adg1R98c21jFfBaV2mHMwj1gxPx9JVbQXha6fG2jQE2S4W
         YWiINQ0QUujzoJO5GDH77zr5rSJgb2hYk09MqfIojS6cfjj3xxhcG6iMutl+Pppk/gnV
         4zog==
X-Gm-Message-State: AB4q+uEGx6MWkZZSd+PaYLuHH2lFGGGkfmt/azFNT2Y7YJJpS97OpiQA
	DfrJHfLtiVCF+UX9D3ZKXtj5zBIeVl3b78UnySeJ7Sc722XAhX+gRTiWpOh1ixTy5IpCcOksMZE
	WtzAj0c4Gj4aguj11iIsaqihfEifpbOkpqZ5gzjXctVfMOGbgv0a86efQ1mRubRozyBzT
X-Gm-Gg: AZFdTZeGbaAuKgqiS2xIsEBrDtGRH06k3nElRNjVGqiUHVfjCWzdyW87OjrY6+J142i
	LDJv0GVeXMNGgX2cGtkmGEk7M2JW9XybJgLR5wPhwGuNL+LLgxa/APpt48YRKiqKauQvERM+igS
	U5fl5o8pJtG0VL7YbSxU7ld2yhUzfq0mFQ3UOaKuQH8p6HpeRs5r44yOS1UPvNTN4/vvlYHd5JT
	K3LbOFrgfz3rdvAjh19UQ3RuU9u+dGhM2+bww0GSkzaNmr7fAfLXSASYGzHE3kF/oBLuOKaKj6W
	79eyzeZYuALI4fMrsGFcXgfBlM5hpEXZbuh3SUmIm/XsC55U/vfkJBT3DXLzU17LaEMW479utx1
	Q9gT+/lH6T5VOCgRP8gXAKSQcEv31Hr6LTYFA9yVnQqlW2Dv4xF9tq0BJ4pmq1NdVu4i0SvjtVj
	ty5z1S8pHm
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr19473830a91.46.1798658997318;
        Wed, 30 Dec 2026 11:29:57 -0800 (PST)
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr19473812a91.46.1798658996829;
        Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Received: from [10.204.104.211] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm58093104a91.10.2026.12.30.11.29.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:29:56 -0800 (PST)
Message-ID: <7d252fa3-7291-4cee-9634-bedc244f2068@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:59:46 +0530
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
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Shivam Rawat <shivrawa@qti.qualcomm.com>
References: <20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com>
 <20261118-nord-gpu1-v2-3-8d6d9908b7c5@oss.qualcomm.com>
 <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Language: en-US
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
In-Reply-To: <cc795db5-76b7-47b7-a2fb-f361c78b5eb5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ivQfKq9mUl-VpRMREfb3AJJfqAvqQZZA
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b355bb6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=GMqeiC-AThkal4myrkQA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfX16kXmKc4RIo1
 OnM9HjQBJGOmrnF3LDMLbYXA5TLpZFQzt3hKhf2TFei0YIjt1YEaXjt9WPE1iO3Dst0mQX4qq3h
 P5GM8ZMF1d6cLe4nvItGTz5e9TlSVYg=
X-Proofpoint-GUID: ivQfKq9mUl-VpRMREfb3AJJfqAvqQZZA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3NSBTYWx0ZWRfXyks5aWFAJpZ/
 1AirMaKfYKBPdQvpp+VCx0EAqHtzceVsRPP3cv6k3mFT8ZF+CnG1eeRgf8lydIdQJxJ5/f/fntC
 gRKwdVKOwlocLVoB+Xf8hi5tIaCV7f9xYUCKz8sibU0DLnc6575InHMDpUrNkvzDmPUIQ/tr4E5
 McpFiTQzed6IzONRSmPaTeLCRC5v2OLWq7RZvs6MqMS4ZU54y5ekGPuPDxc06sZjH3W6UxdH88H
 R4UuB8dXIUYFbrgr8uF9lDdKXL/EMHKctYJaRc3ymH9Dcu6ke2dee7eaJuDgmFNdDZPhCO97NEO
 xS3rhpBuwY9jcDFS7d6VX3yGmWT1Hjh8z7BMy8+8ew2YCgiaX+8qgIi3uR/u7fQXQvKu42XKUi0
 4rJS2mdw7PrVxLwON/lDBzDuFYrhck8pEI1z6WHtpnX1cg+tx+3S0ctu4We0C7lUEYx76TSmKee
 1AJ4RaEdnmKz/aZSUCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300075



On 12/17/2026 4:43 PM, Konrad Dybcio wrote:
> On 11/18/26 12:00 AM, Akhil P Oommen wrote:
>> From: Shivam Rawat <shivrawa@qti.qualcomm.com>
>>
>> Nord SoC integrates an Adreno 753 GPU as its primary GPU, belonging to
>> the A7xx Gen3 family, along with its Graphics Management Unit (GMU).
>>
>> Add the GPU and GMU nodes together with their OPP tables. The GPU sits
>> behind adreno_smmu_0 and uses the gen71300 zap shader, while the GMU is
>> clocked and powered from GPUCC.
> 
> [...]
> 
> 
>> +&gpu_0 {
>> +	operating-points-v2 = <&gpu_opp_table_0>;
>> +
>> +	interconnects = <&hscnoc MASTER_GFX3D QCOM_ICC_TAG_ALWAYS
>> +			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
>> +	interconnect-names = "gfx-mem";
>> +
>> +	gpu_opp_table_0: opp-table {
>> +		compatible = "operating-points-v2-adreno",
>> +			     "operating-points-v2";
>> +
>> +		opp-468000000 {
>> +			opp-hz = /bits/ 64 <468000000>;
>> +			opp-level = <RPMH_REGULATOR_LEVEL_SVS>;
>> +			opp-peak-kBps = <781250>;
>> +		};
> 
> No speedbins?

Sorry, I missed this question. Yeah. as of now, there are no SKUs.

-Akhil

> 
> Konrad

