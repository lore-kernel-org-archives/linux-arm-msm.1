Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905332;
	b=qN/GvjIraLi9Ig5O3UTpUosGhMwcLHWZ8HyRdCGnE/GPLhOCd8AmU7LaB3Natjx3OvGg
	 rPFHRfyiSxBftGTiNVgKugjbtrak/5pa9b6g2kmmREjieoWMDyWLE08OXd1f3m3EF2IwI
	 8AolgdncGnCUu/se0F+/gizMCqqqsovTzUZNn/dh18fuhKpWBPKcNd2hypwF0F4KqXrMv
	 hIsSouV6jSeX1BJJ4g9ro8D/3OzV/RoyT2U7HsFyy4opmbKiwfyDfaeJw8WQt9FHCtqdz
	 d9rBpGM7yHBknJhxA6+HvUBmX12SCimt/wXhgRDU22qRoixTIhWOpsEPqZrNRzOfQmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fXrtoLHbDCM389NIYjfjT2sZMtGMG96iCJxYcfL7pxc=;
	b=V6fUd1Ewub1VyjWQF8riaHXB0YYitmDSLTVUF3/ZlgD/OYRrBkeAOOxzQAXNm2XffaEq
	 hUkWjKIYEHaMIK3xe4vJ9CXXQwbjYkC6IKrgAQ2dtSEsZGS8jBa+Ig1PXC9RJQdEPghGX
	 lpe7xUZ0s1GAbM2o7JBCmg13ayR9eINWLNdhHR6aKIfToYzoxJZTkUds/KzN8NW10hBv+
	 O2C7lmIPanrh0Dm/4Bg7PCWqTw9A+ZV7RUMIkXtOQQLmXfGNyB4BIFfbeknX8PN9PqNcE
	 kMhRv0m5qc83t/Z7pXtUBmgrQ38E1ZaBN+fe9rVCw0wkREW8m0ZQQkQ0p2YI3NNqjJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRJX1yw+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CQPFavfd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97808606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97808606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XRJX1yw+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CQPFavfd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SEk33900677
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fXrtoLHbDCM389NIYjfjT2sZMtGMG96iCJxYcfL7pxc=; b=XRJX1yw+aJIvW/Im
	u0OUL6yjofs2RZwZ9txpzwBDs5C3GXgDCmpbxzmA3CFiISig7u6at18/1L6fO0AD
	FWPIJnPrVji+i8sQu9/bM32jnd6XOXkH9FFLAh7jBtqntg1HFB+6MqI1rXV3CNaX
	/F1EYY5wf025o1qM0faDrebCPJAolzyG4GOe4rGRwoO65unIkmeQ17YjNJquieJt
	nAkqUiJ5mbkSjbSBkqL+Cxy5PukVRVZvr2QNwOaqk/dPTdxK/j6Bh1BpI8E8g+/T
	GGzno65H3YozoqyeVimEyeu0qozPTk+l6aaqvLt+QS4Xp8YHT6lGF63pcFd2MFQX
	RxbULg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjh33t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 12:22:10 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1627246137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 04:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905330; x=1797510130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fXrtoLHbDCM389NIYjfjT2sZMtGMG96iCJxYcfL7pxc=;
        b=CQPFavfddeayLgqf1ZnaZlL64BBXuM8DRNittGEpJk+eJq3XTLEprKtS9VsjdD0v0a
         esHrSifujOQ/A4dsqLUktkNlw7hK15yFEcQPbHbTplfrr5vmZ0EWRjaW45CUutTHPVId
         b8YVDmhBWEFsJh10zOP/yD7hSBYZmjEQHnYY/i6hLX8VKuo6qCWkZA35aAx99FplPxZx
         8HTnFMaFq27GRR6bwU/A4FNxhtn+CYp6oftCITsSpajQjCRUl8m8Lab4hYEPpm6r7YYG
         3EisUeN32Dbw6A1b61R2TV0zN52OW2Yf3fLQWAV6XoYhhNPisyQtk6m8BsYJea7EcjEw
         jfbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905330; x=1797510130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fXrtoLHbDCM389NIYjfjT2sZMtGMG96iCJxYcfL7pxc=;
        b=uDn0jiOvMR7g6J/9lYbAg/j3HUcRDTDTutVCvPQM3bz39UsLUKW6KSvhrMUYaFdUd9
         A9Ohp/fuv4cBWoxmE9QU8UszxVDJM0khOmxHb9C5B7QbVC/tccH6YK5x4BdYryDsTl1Q
         iqrrckoOuREGsqLS5JnjEWaPGvf2lYNigpus02FTfrel5mYIvEX9v5qk0unVsNYseEyO
         b9SpcBwcC6mxn5ELkJPVlbHj4wHAqRVKpER866Czq/NvExMBygkJHWjlK/LDyvoMZqng
         IO3manHwnGCocernKeEy/H2K5MwEeZF2rne+eprAlUjifDu4rFIaiB72i4U5OwbztaNA
         maUA==
X-Forwarded-Encrypted: i=1; AL+hErFAX2CXdAbz7y/3EvAIbcH2vAShryEvxARChOzV6Z4UoxaLeIJI921VUM6iGOzmTMPEU0m95LjHfpTLRFFS@vger.kernel.org
X-Gm-Message-State: AB4q+uGzeFPpWUzVBCff9owUN+8CUKJj+Pa/Dt2AgylKgkmfAzPv7/6x
	hwYzFxSCwah/BRmIifj1K1fhI5NT318Ok5L2Devx0IgEp1qXtVB0OMql44pq43Fj7tA8V4xIUb3
	YDxhAaJtJJ7B6hDSQQlNpCaC9SOhD1/SPPAW7Q4v31LPZm95xYeUW4Xh4TztGuLcKtU96
X-Gm-Gg: AZFdTZe7fnvZSF9GQcYtGzQOfZEGMVxUkCaVtERklud8zBMySsRfPhRVYaceUk/1WaI
	EhO6Nnm6LKGFrIJc5G4FjSA03k9uegfL8uxq1Vg55kWZh64XoN2rOly1iQK7SHsfxvTHXIZhNsb
	4W7IqYaDs3bEAF5ONwxyFiMQ2AeA798K7VoMfLQGCWaDKmqq8M5PEhWrGF6N1/SKyPFcZtytGmf
	kWdAw7jBhoCpaTi1s1kcyRIfkcgF/2NqbW+1CgdwwNjZWNTjY3zRx/vx/GFxzqidOM5j4IXGv9z
	phxMvUymRVggY8uowkAHfecwMYxliYUHTm4H59uhZgQAZZ5fwXxXhYPbWO0r9j6q0fgsLs9kGO6
	MpaHx+68vXBlBpFQTXegexkd2ooIZKXzLhWyEtYw8MmSlZdAHMThqXRa0NWWVSbeJz6u+TkEED/
	eZYd5z
X-Received: by 2002:a05:6102:6d0:b0:7bc:1de3:39b0 with SMTP id ada2fe7eead31-7db4901a781mr3473163137.32.1796905329786;
        Thu, 10 Dec 2026 04:22:09 -0800 (PST)
X-Received: by 2002:a05:6102:6d0:b0:7bc:1de3:39b0 with SMTP id ada2fe7eead31-7db4901a781mr3473135137.32.1796905329277;
        Thu, 10 Dec 2026 04:22:09 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58f7sm13112477f8f.12.2026.12.10.04.22.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:22:08 -0800 (PST)
Message-ID: <b6b71791-42ec-4aa7-9e44-d7869f6c1045@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:22:06 +0200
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
Subject: Re: [PATCH v2 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <b7ved7pbnolHS7_UAHgGQcxq55VpJoHtXggpdqOy4733rJhQfYz5I_O7yNVYuzkpD0lb_IN3T1JXAkaOIOfxgw==@protonmail.internalid>
 <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
 <6e65c6bb-7e9d-45a6-925c-50924bf1e9c2@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <6e65c6bb-7e9d-45a6-925c-50924bf1e9c2@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: v0Gh1NSlnt8Fcfb0CLuJy2L5T6XYKbNl
X-Proofpoint-ORIG-GUID: v0Gh1NSlnt8Fcfb0CLuJy2L5T6XYKbNl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX4Lj2hLQgW88c
 G5XxtfUVWDBtRyBvBc6UGnQ5DQTtlJCEl4bcW4vLjVbySEncf+nS6OSxhN5SHdPQAscKEyeudaL
 u6bj5/rWqMrcwfb+7tmCtbiIbj79Bxw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXwkmW5Q3kOr5p
 F0hKvMGvALprqY4RanjdwjiOPHvngpZxoCLkZ6Z3DW5w+3TQKd9viMExk15B2jCvg8wai71PuZv
 f1cLAIb5eKRtMYad9GT2V4xgKbDR3LbpracxzEI11DgPYwZ/m643NFQFYLEtVIDOvBBM8Nu7Hlc
 +4szXyX8rEtMZniFYXHHA1hexIVha/0zSYPVQsc1EJ7C9wp+kBRILgGtqRmvzfx6P68hBh2neoE
 osUb4nawYSA0k/92iODj6aSDKxNE8+S/+K9xqRwHf48+7gW5SqILT8wQNtsfvdhVxo2cZ2laCsJ
 93pbBLc/oolLRjk0jKQgqTmAuYdf7EEF6AnVXM9Hkcqww7WkKEEqFSLuhDJmWV5Id54Rgr3B3lh
 5wnDjdmrhuQjHuzU12IEo2qcmfpYVLX/+Iv+2AuXaHJTkH/MYvmDJTBiiKnhYrL4JcQnC1oxQdP
 qNzabmHgq0Y1Xot/zig==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a9972 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=w4iBseYOevZNgTq6XocA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/4/2026 1:10 PM, Bryan O'Donoghue wrote:
> On 04/12/2026 07:53, Atanas Filipov wrote:
>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>> the camera clients, with one node per camera NoC port and one node for
>> the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
>> and no camera core AHB clock, and the camera NoC registers are at a
>> different address.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++++++++++++++++
>>   .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
>>   2 files changed, 177 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/interconnect/ 
>> qcom,sc7280-cam-icc.yaml
>>   create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam- 
>> icc.h
>>
>> diff --git a/Documentation/devicetree/bindings/interconnect/ 
>> qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/ 
>> interconnect/qcom,sc7280-cam-icc.yaml
>> new file mode 100644
>> index 000000000000..2d8bc60dd3be
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam- 
>> icc.yaml
>> @@ -0,0 +1,156 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam- 
>> icc.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm SC7280 Titan camera NoC
>> +
>> +maintainers:
>> +  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> +
>> +description:
>> +  The camera NoC connects the camera blocks to the multimedia NoC and
>> +  DDR. It has one node for each camera NoC port and one node for the
>> +  camera AHB (config) path. Clients request bandwidth on paths that
>> +  start at these nodes.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - qcom,sc7280-cam-icc
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  clocks:
>> +    items:
>> +      - description: GCC camera HF AXI clock
>> +      - description: GCC camera SF AXI clock
>> +      - description: CPAS AHB clock
>> +      - description: camera NoC AXI clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: gcc_axi_hf
>> +      - const: gcc_axi_sf
>> +      - const: cpas_ahb
>> +      - const: camnoc_axi
> 
> The last two should probably just be "ahb" and "axi"
>

Agreed, this will be done in v3.

>> +
>> +  power-domains:
>> +    items:
>> +      - description: Titan top GDSC
>> +      - description: CX power domain, for the camera NoC clock rate
>> +
>> +  power-domain-names:
>> +    items:
>> +      - const: top
>> +      - const: cx
>> +
>> +  operating-points-v2: true
>> +
>> +  opp-table:
>> +    type: object
>> +
>> +  interconnects:
>> +    items:
>> +      - description: config path from the CPU to the camera config space
>> +      - description: camera NoC HF port to DDR
>> +      - description: camera NoC SF port to DDR
>> +
>> +  interconnect-names:
>> +    items:
>> +      - const: cfg
>> +      - const: hf
>> +      - const: sf
>> +
>> +  '#interconnect-cells':
>> +    const: 2
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - interrupts
>> +  - clocks
>> +  - clock-names
>> +  - power-domains
>> +  - power-domain-names
>> +  - operating-points-v2
>> +  - interconnects
>> +  - interconnect-names
>> +  - '#interconnect-cells'
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
>> +    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
>> +    #include <dt-bindings/interconnect/qcom,icc.h>
>> +    #include <dt-bindings/interconnect/qcom,sc7280.h>
>> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
>> +    #include <dt-bindings/power/qcom,rpmhpd.h>
>> +
>> +    interconnect@ac9f000 {
>> +        compatible = "qcom,sc7280-cam-icc";
> 
> We have "camcc" so IMO this should just be "camicc" minus the hyphenation.
>

Agreed. v3 will use "qcom,sc7280-camicc", and the same for sm8250 and
sa8775p.

Thanks,
Atanas

> Otherwise this looks pretty good to me.
> 
> ---
> bod

