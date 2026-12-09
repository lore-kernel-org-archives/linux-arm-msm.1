Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778814;
	b=LNli1pUfpa/2TX2h0BRU4UDuHsn9IksVBeEn/Fqm93YdWE6GbgHCKcKa3eU2J5e4J4DD
	 nCDrbQddK9d555HEILjCawAiMoKcPdimwpw1Jh3t9CjYOESQw9Bq/BBb2wgHjJUYd1GVX
	 QD1y5/66UneeowM+2JWZhVkqgrt2U1J/cqzcSBLishWKYk0HdPeHR4N1wOMVWEwwTPQ5o
	 bOj8+6CAM/AhxeSRTqC0MNqj0Wg82/5c5SRwSiN+vk55iEFw0pe7uDax+YgBnENwmL1At
	 3z03XC3em7nvhNkLIBj06Jz6gzzVzgcrSW84KzlHVe+2kSa7CXL1KU6MOUAGY6rdANQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
	b=HQ3BMeDoil/gY954XFlbZHN44jp7V7ihYRN8DbIeRNzqR6qvXXJm8TDNQoCaaAVA+aOe
	 MTF/g23cjKShGZa69rB0xgE3HCg6xUs0yFOb7aD5lxbMVKGBgGOYGWzuuSuBQDAFSI0L5
	 uNTuNjMK2ah/+Ovr84B7147y4NaTmbkC/6dTKWWTwKnODZZgAdAf0bQuhw+SqYmQtWUgN
	 bDpdTLtgKTtrhGKi6AnoAFS+8FREm9XQ1oNdjWpaflCFUqHhKnPL5dCM4W/taZw0SU/FD
	 ZODtymD9f0ufQnulp/TTCiGZYmRYa2b4VmUlF4qd3dd4bcVrsmPaw3D8gGUffg/Za5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LI/spsdm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 227DE606A692
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 01:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 227DE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxZTGWrn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LI/spsdm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk4NR3769928
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 01:13:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=; b=jxZTGWrnCtTyIzW+
	sOdPyLTOG5bdVdIRu+GyVAE5wES75ZFQCgU+V+eC0mzWfU0MOYkNxpGUkiL8rv3K
	xgPBoBPI8UgtXXkEBpEL7hjh77LTOFKWxIVGuc+Gpb2Qazf5K95i7gy4zHD/J77R
	WU6QAPX08GBpjPvNIPbRG68zrCc1qDgMGbJ+56sRz6sBHgpzZFPjn8HqcF5YqXbm
	dpJmaCrGz2JruCtRE9Y1lqNy4Q9HA5KlSxQmzs0o8eid/AFuwF8Iet3SZ8mthQwu
	pzfYX0P21DLHH1GVDVfcrFUW3dNIAHvkxTyVf+GfvDmBkPikHn+mcuSbf3hGjlmo
	OVWCIA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres90h9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:13:33 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso3845585ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 17:13:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778812; x=1797383612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=LI/spsdmfTxDYOJTam0yzHocHM6vsyIbT3ExMJNYT7IYC5HaFznbGajPDly10u6Ol/
         jkBW3VkUiZUYM2cqNR7KzSfhbduqEnXS7Z6g+hJQ5HXk7OQTqT4Da8ZFXvxV3IccGc5v
         Vlin3tcFbn+OyPNx3wqtDLVC/yfbh6tqpm7SQw4uotgW5PrkQMZjAM/9pLyxJodfzANG
         ELvbtigluN43jPISLkOpp03vs1YnbU06mucT3Zjp9DfgSrRkjvCG59LU7DgZFTPa+k/h
         s7FUJ3VmCGNA7bByVLHs5lIB02MkjOpLhrKnr9oIE2tLcO5lT1o1pTblpAk7XDkHN5Mm
         6Nzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778812; x=1797383612;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNVcYWiGFmL4b9Re4oFAa/tA9CE16dZxvi7CURmI2hM=;
        b=HLR0Nlk2xXqGZHqw7DFUTluicsF0Yx9b0RefGiJv3BPl52MJL85r/1ai6DI5ykfh3O
         +9EBb2i3atKD7W4cSE2DYA4TSJRHzWG0aikSL+sYQ7Jagp0jNRVEDBuL8tSy54xi1Ntj
         0O5oA6Zng//sD4zXLwvxXKl3jDpQCoqS4b5atoISL4jYQwe76XA3P+8t7dUFS4Rvoom9
         8jhdD2mdWtW8rWHMF+9XjWh+cA1hBGrR4eYUFAB1oZ8EsHN0LLC0hx2Y57PS96f3vO2x
         5zGN13ovXqoVVSzlyCFievoz/EToa6XtCt0YcD6/+ASiFhYm25ExdKvWKB49bbDQm/BG
         bZaw==
X-Forwarded-Encrypted: i=1; AL+hErH4oGiTeUFaspK4IXBd8v+uc75ZRNjHu/I8aWCQ9HUs0VvAqlP/VQ9Iu8WH/dwcEwtHy/PjqxnBvZougf8L@vger.kernel.org
X-Gm-Message-State: AB4q+uFx0xXP72t71D3+GKCq5oLtr4vz5pJ7HCoK7PPqZQ4nWXu3viOf
	TGU4vABvQlTm/JC6P1KPr0WRAYwsSrP4S7WyHWmgyPKwpoGE846Q7fKVS/HHqosZRk/chHyNv/G
	Kt8GRypc1kT2xvFMpjMYy+hQodU/9cpNfTNG07WXHFYCbq79dDUUhc3GslpUZQgCVE+Ku
X-Gm-Gg: AZFdTZcImKY5F85r2vV5zkrJLDkH9Rj6PZX2vIdVk6xRaUA05dblJetJ/EQOLlPWxSM
	ovcDSetbpMMfk2nzUyFPejX8WAq6l88L/kxhT7TQMe1Fuz695PhedJwVQ6k4czhlz/jMUTT31ce
	naGaf0Jjo/4UvEbf7DQB9M+s78p09jShTZuD12rKudG6yNE+/kT4NV+o2En9HerAwycqaxAJiGw
	pp+xvvsxV7OHL1NfguGH8sg0etXdyT5/KnnESGRHopzP6vpFQ1ATcBhybJCdj7BENWo8nTHug8+
	VCxYZsfmCafAfME4syCLseRAKSZAOAMOCFQWFJZFp+ZRsfP/znn8D3/a3J6QAqP3NxA51/bWVXF
	tQjpWNZBFqcj71hoQqUFClgLKUuwOcIGgYE4RfPms7q27qiLExHjMJ48htEfgKd+PeK63
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921545ad.61.1796778812574;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
X-Received: by 2002:a17:903:3708:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f42c56cf15mr10921225ad.61.1796778812133;
        Tue, 08 Dec 2026 17:13:32 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f66a0sm4353065ad.65.2026.12.08.17.13.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:13:31 -0800 (PST)
Message-ID: <fa5b83d6-0d9d-4bcc-b0b1-c4d18b5cda21@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:13:24 +0800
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
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
To: Rob Herring <robh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
 <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
 <20261208141734.GA3785387-robh@kernel.org>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261208141734.GA3785387-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX4fm8W34jRxJA
 iPEbvzJhlzJb7n6n2TSNrozbyYR/BE7Iu3+ejTDNbcovy6zrTAIhf3PicPqXqVhgm+A5CKUB7fK
 st0jJ0hujQyEi5wuVzrFKQ4gkDAgkMk=
X-Proofpoint-ORIG-GUID: 2Gm45I95eMdZJFmnf8HOSEikKL-aAd6-
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b18ab3d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=c3QgR8uPNum78HvK2d8A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfXwMAtWBaNmh01
 +60N6xR2w98f8dikn+goXnr6VD2TIN0WrK1vFjr7ZVkZhEexWCdtQcrebfwb/XjNlNfxQCl0NR0
 ip0fiOOQCTJv9ErJ4Hb04iz8Cv27STKMGLC4x59ZEdeELLz5bhrlO2a0vnIwcixYOak/ZD58Rcr
 LBuHagOzCxdW+MSJjucG+a15eX3XjU03yC2sBs1Q7OXkJ7LXloeF8BAu7DR0mltL/dvNpKLNWJ4
 hl4P1b0iShKVpvNgaldFntJgdyTrR1neVppAoOcb0epMR9+ucfb5rjYHNblUQDep2FUOqvm+xWr
 GsvG0FAF9OVs9cI3592YQAdhkvzfmNzCsOceaElRG97EfB2U+HNEpv3IYlIY5TnNQ0wzFOVFKfg
 zKy0qOybCWjv/GOk43LjR26W0Z+bqMXb9BzvmKMdLjUrGBEZLXo1i0cmV+I8C6QXrBlaDRrdbIQ
 WRQWpVmCrL9t2sSWjrA==
X-Proofpoint-GUID: 2Gm45I95eMdZJFmnf8HOSEikKL-aAd6-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090004



On 12/8/2026 10:17 PM, Rob Herring wrote:
> On Mon, Nov 30, 2026 at 03:11:33PM +0800, Jie Gan wrote:
>> On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
>> (STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
>> registers are only accessible from the QECP, which configures, enables
>> and disables the STM on request of the operating system. The stimulus
>> ports remain accessible to the operating system for writing trace data.
>>
>> Add a binding for this STM. Both the control register region and the
>> stimulus port region are described, as for the generic CoreSight STM.
>> The control registers are only accessible from the QECP, whose firmware
>> identifies the STM by their base address. The firmware service used to
>> control the STM is fixed for each SoC, so it is implied by the SoC
>> specific compatible rather than described in the devicetree.
>>
>> The Maili STM is compatible with the Hawi one and uses the Hawi
>> compatible as fallback.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
>>   1 file changed, 76 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> new file mode 100644
>> index 000000000000..1461ee294739
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
>> @@ -0,0 +1,76 @@
>> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm QECP owned CoreSight STM
>> +
>> +maintainers:
>> +  - Jie Gan <jie.gan@oss.qualcomm.com>
>> +
>> +description: |
>> +  The System Trace Macrocell (STM) is a CoreSight trace source for software
>> +  instrumentation, made up of memory mapped writes to its stimulus ports.
>> +
>> +  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
>> +  Co-Processor (QECP). Its control registers are only accessible from the
>> +  QECP, which configures, enables and disables the STM on request of the
>> +  operating system. The stimulus ports remain accessible to the operating
>> +  system for writing trace data.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: qcom,hawi-qecp-stm
>> +      - items:
>> +          - enum:
>> +              - qcom,maili-qecp-stm
>> +          - const: qcom,hawi-qecp-stm
>> +
>> +  reg:
>> +    items:
>> +      - description:
>> +          STM control register region. The registers are only accessible
>> +          from the QECP.
>> +      - description: STM stimulus port region.
>> +
>> +  reg-names:
>> +    items:
>> +      - const: stm-base
>> +      - const: stm-stimulus-base
> 
> 'stm' and 'base' are redundant. Perhaps 'ctrl' and 'stimulus'.

Thanks for the comment, Will update it in next version.

Jie


