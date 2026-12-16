Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428754;
	b=VCKhvFHZaLWEHsMysjBmBiXhK5RbhNretvwrZcUGRoCXcCOmGeerVyo7n0owyJvnZ8Eu
	 /443GuUfO1tYHsmVwwIR7RU7iIg4TQ9p5CuPxr6ADcASCGms4L63RjHx1nT9jGHA7cIPj
	 OtuZwW7czuWNONlK7UOmVgcQeyzUK4nCKsgGgrzKO5eB3eVRgjhJ1o8g5H+uOQzqu1czL
	 KKQcjRPmkyz5nNJvV/I5OkPOOXOw+VFpNBvzx0hRoGrFydOV/jW+9C38IgaeqDTRjmK1W
	 sf3AFG7GUt3LTD6/ABt787WlliZ3TeW8h6z0V8WHenjV9ibNIQE73fy6waxYpujP7YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428754;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
	b=RwpO4H3YvG1zxUdiZTJa4XDthiyTzKLxpPwT1AC49fnecMunbipK4sajfcTrhhAYOUWG
	 SkWmTY7+CE4zofs1kKCjuDS8Ig6/P87lYMzIUw7McRtD+kcHTdLEAPZkFidW/byf8qD05
	 f5B4FfZVH4n8Qci/rBkXGPnF6r3sByzlqQL+/5+MTxjQUvbIvQl/S0KZFWwNXNdVrs5hs
	 g0Pv8pgsyNJmxu4urqaM5c5mqTmge/JAmH93sviSRQzqgv3aiAxUgroBT67i5F6ftETg/
	 3NfRV93waqbw6XIwGY53aq1vEdMtyvL5ZwNKcdRo6bL/nqngBvT7p2W8GpDToA77Ljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFsyJiP6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqJqJgdY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84734606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84734606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFsyJiP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqJqJgdY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbA4Z2935687
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:45:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=; b=SFsyJiP6tjRBPy5Z
	xzVakoVrtoj7CTOsR5/MSzrDIMaYGXH3P2CLBaoiSijYdtW7AiaJF97yHJx57sXD
	E35eZE+BzGl84TviSajvHbs1/EzjvT0kcn3QEk+KYdekP7jJkWSJjceMIB0tC+Dn
	NQ4xn8N7U532cM5JO/CO9EVof+Cbdnb/6Iat3PCz5yho4L20DjYC3qe/+cBoS4fb
	B8EOrT2Uf6G/VMUBXOYgRmc7UH/53GK4zEpeIPS02j4NVc+cdvrQT40VSroS0UPx
	KV09tAB0tuxkWyWq3Y5I2b7vFtfqZbReQ5voOcVG2DtoCnzKjMvJvimWsdqHFHPl
	3vPmXA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46h51j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:45:52 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce12199112dso120153a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:45:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428751; x=1798033551; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
        b=cqJqJgdY6vQd2ZiBJF0Xc5VPmmx4m6uKieT01tKSGdd7rnLEi5h4ruadUtQAHD7DLh
         Q8KU54D6A+BKGuS1RG+TxHazSpH3p9dyj3X8xQoRlpKtFdbazSMmZfcRoLUVzy19pyDs
         QD31UmqFF48gXG5NJ4Kskb31YuplTsoH9/32uucCOAPtvZWkIARxz20UOxt/O2laBNCz
         2zWEDve3kNLz2YVnKaoxMCMIIbDH8VA8LcsVybwo7GFkYj4LxTado1OaaNlGrfUepSwI
         Ok1PZw3YkSuK8rnvmQWoI3a2+iadzci8FVoWLa5IfWgw/deTIT22uW7cEHMvRt9Jh8Er
         o8/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428751; x=1798033551;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICIBVUfGxHrMddN99Td5HMwmmSRExbvdnX/FgqNt2fg=;
        b=yDb2P/txcAhGDSPUlayJ1ykJvRdPJGRgpPub9VrptrDZWYwK0wc/maavltIhk06iC5
         B6lLcssECvrhyMoVn5a5MWwk7c5DL+a9V+m54BCqehF1sx5ZKS2J2oQyKEhllO4JYx/j
         u+SmOI+6URoiSrrDuXkClXsyH09nOzUidf/zGMe1RPoc2yqCmd5IZ9LZW7GZbDfqUcGX
         fR6GhxA2j40KITe+/YlmPAHzrt4ZljRi0ublj6VpHUvntSOXXTi2JmfVptOJuyF/S0jT
         N+iHNvNIZJCnfdlpb40s/MVwaZP2xXa93PzCOxhj9cYTHu1x/rK8nlye66GPl5z/P6Av
         kR5g==
X-Gm-Message-State: AB4q+uGyeXMzLRwivjc9jV6wrX+t5gp7qihYZCwP81K9XAdIf94WDArz
	ePgCq6XCMh4ZZLlEbZ6vMFGo6MNBx38T3q8pt6Sd0QcVl3hLoyJuyB593tXw1eKqrCnJ+1yS6Pk
	/xCSmEe50P4/nyb1YdnAxK+IrD2tXfWUnBx8cCx9JDpK0mD5NeULM6iZ6NZLxHBGZOBgu
X-Gm-Gg: AZFdTZdCCesJ3DoKb6ehJrbTsC5CrBKNceKed8DTdWqKV0v7MJm9ugPJ1tKyuy12Fns
	94xYNrJHj3lBlUMBAv/dDprMMyGH6DfGbtDyBce2PUsuBj5/KOdoBwBLhnKMAfxQUlyGlyVBKeS
	P4RS0dHuXUH2mq4vhBLmDVVuVZdKsn9xuxrVk0Biv9kHEy0nXj9uNovLB1SKG/RVfFqEGFMJrAO
	aGl7YBCTfuOjDixXLIkoQk1mpLqunWAkg6zg2p5Kr8K+mD7KQXakQ8dLNC4D8dRIwnupOPumYJ6
	3ID+anZIZJS7YOUmB4OOEAvHVDIpC+tz/QINiP6vd5LhSp6Sxzo58N+qaS7kYAu7xUQ4/wvxmXg
	TtsRZArO08MNa4pf8u0GOJFztRnUwuAL8oUL68bim9aAyit9C0ZVFkKt/fIDJhPKUZY24QYk84Y
	R2TvOZPeK62ptspGCyYNk24l87ntKV1aPG+bk4w/A74+V8p6gz8schPeq4AQuKcKM8kcRCMFNL6
	mY=
X-Received: by 2002:a05:6a00:9508:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f08797f068mr3474130b3a.0.1797428751012;
        Wed, 16 Dec 2026 05:45:51 -0800 (PST)
X-Received: by 2002:a05:6a00:9508:b0:8a0:92ec:5f1c with SMTP id d2e1a72fcca58-8f08797f068mr3474098b3a.0.1797428750281;
        Wed, 16 Dec 2026 05:45:50 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5503391b3a.19.2026.12.16.05.45.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:45:49 -0800 (PST)
Message-ID: <b431b9ee-0fb5-40bd-ae9f-63842d735323@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:15:45 +0530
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride
 board support
To: Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
 <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b229610 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=jciliVjvmKmholW9YRsA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: q6t4CsEd29tatFg_o98a6nf1rlSDDTT9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXx02GQMsNzg0o
 nMlrP2aua/CesfJVK0/KVyLNaw83GFnrzpjXkrvBqeD4bwrf+NGmHomjRnfV1FD8M5ynrEWXn7p
 xJhh1dj/mbcNEfgJTOfTC9zPSXWCa1U=
X-Proofpoint-ORIG-GUID: q6t4CsEd29tatFg_o98a6nf1rlSDDTT9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX0IoutgLBD8Ub
 mfSaol8aWtMvDacbDWYdl04vjYDo1ojz0GG4ph+UOpxlkvk0McbT0tyboVxjg2B69z/X3NaqIph
 AWllrG6Jqo1wbuNdxrxCGb0tlVZTb8TNz+rd5Phagp5cwt11KmY4ibTPccUV1An0pkQ64UvnJcX
 U0dZhGZtNyxPVdkuPtWKBXN8sIQqDh8Ym31CA4F8X4H25JVZPSDsPvAr2LuVaXV67AyJyjtMVsc
 iR19CZZ7Xr+zebsKaVgnLItS2zO//hq58NU4EqREUsx5ZHIcE490JphWYA0XCO7F1SkmxPRRxMu
 Y54MWTEtiUhglmV/AiQFib8sp10mIGTxJcAY2sX/M3jlD2sKCx+UHtWZGqjHuUxESEl4fpOKBAf
 nNdWJMxUs25NnL+he8CsGCi+lva0wu767IWK89Dlbhvnj3dyM+3fTBkyOoZUi5Yfe6FQk1vI0tt
 VWboBoehuk6ZAE1MVqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160054



On 12/16/2026 4:26 PM, Pankaj Patil wrote:
> On 12/16/2026 1:19 PM, Ninad Naik wrote:
>> Add initial device tree support for the Monaco SA7255P Ride board. Enable
>> UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
>> thermal zones for PMM8654AU sensors, and SCMI protocol nodes.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/Makefile                |   1 +
>>  arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
>>  2 files changed, 224 insertions(+)
>>
> 
> [...]
> 
>> +&gpll0_board_clk {
>> +	clock-frequency = <300000000>;
>> +};
>> +
>> +&i2c15 {
>> +	clock-frequency = <400000>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&qupv3_id_0 {
>> +	status = "okay";
>> +};
>> +
>> +&qupv3_id_1 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi3 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi9 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi10 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi11 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi15 {
>> +	status = "okay";
>> +};
>> +
>> +&scmi23 {
>> +	status = "okay";
>> +};
>> +
>> +&spi10 {
>> +	status = "okay";
>> +};
>> +
>> +&uart2 {
>> +	status = "okay";
>> +};
>> +
>> +&uart7 {
>> +	status = "okay";
>> +};
>> +
>> +&uart12 {
>> +	status = "okay";
>> +};
>> +
>> +&ufs_mem_hc {
>> +	status = "okay";
>> +};
>>
> 
> Most of these nodes don't have the status as disabled in the dtsi, this
> makes status="okay" redundant since it's "okay" by default.
> Please update the list accordingly
> 
All of them are disabled by default, the QUP wrappers, the serial
engines and the UFS controller have status = "disabled" in
monaco.dtsi, and the SCMI nodes have it in monaco-gearvm.dtsi. So each
of these overrides is needed.

If you meant a particular node, please let me know.

Thanks,
Ninad

