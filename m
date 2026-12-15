Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303274;
	b=rSPrjSRoaCgk1QaGbgEIU6uU3vYwM8IPFCb4gEfAkjtsio+SL1qC9CQqooDeLTseIKQV
	 MWmdWCLhYtYPzhvE2uECD5iQw4r9w6FkaoKGXepiCX8LeygGzAg2FTO6V5Y81AQ3q0Qvi
	 sFUMJqdqAn4MVUdX4ZOx4fogH9BXPjR9IgqdE21IlpU5xFraA/tD5IzMgpJQszUw60yeD
	 AdB7/WTuBcZKyV1UrIJ9ToIQoladuo3Plke0+L8UP/dlmy5/qAkTtGu+Kq5EvVR1Tyhnr
	 gfAx7mDEAaPnktlhY/uyUIQexkgUesjk0A7tbdlzUVPZviKoHbRHNbQxgbn3Jh9SCjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
	b=OVM1xN+o0ps2h4rEHM21fuzrKeERE/LJeXqnrxlv7h07DSGiU1jQ5Mf/l63YkPpPwcpp
	 gGo+7WQ9Khm0OD/NQLFrbBwZO2LTVhMlHEAh92sRKFfIJGIz2wfT2qgbWKOelWbJ9pC72
	 U1PyFsqvfm7HmH5NUECxUEAZxSQf65+s0WaIDMMO9KA5eK1L5HWLInA+pa9vUCZr+TvY0
	 fmhynUUJHwqyQ08HrL3K23wtPVk8qzC8njAtAJYfN9jdzzqqEDDJ4dWAmpjANbjlxobKl
	 +mP/KVlEHEkqrlAsYgToxBatluu9oKo5bdaTCLvdpIou7qtRZqVzquq7T78YeIBHQOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPdjgoVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hCmn4R4U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DBB606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DBB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hPdjgoVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hCmn4R4U
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6UhV3178089
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:54:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=; b=hPdjgoVp9nVsGxRo
	GDo5reW2gqZoNlx04J9XXjB+YG7HWi53pW68/9kVGF0MAQdEPvkIFNfC+zgASgle
	RO1DTPGDteBsNQmRudf9utSRgqUxuiWLT7vy9iGx1z8AnpxqtBU+hqmvwkMTIFeV
	wtZWiSsdSwlk77CENCQR9F2RiWAig2L39CC2Y1OJGeHN6eu+erB0k8iP66/sgUbi
	7Ti34wznM02xS8AAhhf/bglFRmGBjvr1nQ2225s1PUnf+NRxDlvbPkHT/EHhszHX
	JnLFRMKMM6eQhCJeSN1CdKX/SFlZZLhZC4EpoxdNaN1N1WzpmNzKrWdU1AOqFLOK
	BT5vfw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98bpmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:54:32 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so273010a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 18:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303272; x=1797908072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=hCmn4R4UvXZz9Gqjj/1jdTMbzmCKqUVPnePnoZNBaRExIRsG2fyct5UFhQwDck8mg9
         Ve0fvKP77414GA7zYe0/5Jq4sSdGIWU/2t7F951z7OevEWAAjFD94akkMtX8fsuzqfDm
         kpb3JIrolijMSnwx9G0vLutaVWNosGbrQJkEpqe0KhUdXA/68kfbyViCcQcjOr7V0TIs
         +1K5M+7QeSAr289wFjGSflSmBBzss5tFybHtpUrVpomS7cY92yN9WIHKwvuEWVidlabs
         9LL7odm3hn3AqPmS3LroKiVQ/U730rX0tY9KW2C5hJm6VHuvEHDN6vlbvf6brM4rtell
         P25w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303272; x=1797908072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7b1qenuOzdWJW8wXKHvfRsTKjra2xgSknKO5R/g7kQ=;
        b=PIaf9qJDRgzevb69WMyY8d0upnweT5L44UMnp4PQkLEL50jQhOa+vB86vkpRMnjJs/
         4T2FWhrHfi78bKK9xhqF1/LyHy3ofgZmaUtHlj25HVfgTG8YyqaaLWk6FiWAgotJBPmT
         1S5FybPtg3G3/cW1JO5y4rIM2oBRa2AjGFv/sgMN/Ym/qIRCLsXymKw5H8ePIJyJwAbs
         xajUGUeZgr9ZAaBVF7tYpdXeDVPGNJ519jWE8cLm+rsUZCHTKQ87llTbi0Q0UdMMb42K
         RBF2iB5U85COYx++1eI+ccw9hgG6ZetjHF22QzGfzY4UFSfIEuTnTo6IqzhuYjRbw38H
         KN9w==
X-Forwarded-Encrypted: i=1; AL+hErH3Qj4eTCPwAAhc1/S2FKhTjhW4P2GA6R0HAIZSEJvZcdE0XAMtJp3Jz8lA3zx3Tg8SskMrB8wbU4/61jZY@vger.kernel.org
X-Gm-Message-State: AB4q+uHqB09ycnlikwVyWvBrwjjsagxzPhkWJerUi+LQW+t+T7uWOdCs
	WvxeXIC5SaO+BGKlQ2BL1xut7GelekIZkAG/DGOvyDNCQXPd8U2cFVIfJg0a1nL8ZJan9aist6W
	9N+KF+D7q4MUOQo3ayWWvSctM3aRPYqkceauHtfdcZ0mH34I6rLKndPMvmVJnTpdqUs6M
X-Gm-Gg: AZFdTZdYQ/FgKGAf75Cg0LLwvfDMXj0CYDSOXul2XYwT7OHFumVHtjupX1DEHpwvKAR
	jHZZXwfjzl3IL46OXg3VSF5LdFdFLc447IvcADj6vDuwDAl6rA24XsjkPThEyaHlgRLK9DOFrFO
	dYFlJT6YLpfp/yA1RF6oaVNupkL9oMSc4RxgcKGc2jwrMuxURdwa8FJkJgB8h8mqhOrnbi4KRE/
	KiNjPLIoWZhZNlmyXY0as8SyJBE0OKeGOKN8apas16tvvU4NcAVa2HEkOk/GgdqK/Jsi43Xp26e
	Apt5Zz1mnrNKn8+HygtV2yAKDBEoQqA7KEthQiqOyGdviuSDSKLUvz/6j1pqh7Alk/A06lOxJuz
	nOZ9nCl8K98ivkALs8Lk+IBqsTKGmCUkLJ58BYi1XCs0eV3nqGhafqYSZSFtMLGrGHk/16LLpaf
	i+1Gj2gfAMpkwo5GMO89j+wnb1buMDMNtqEw==
X-Received: by 2002:a17:90b:580e:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9314974a4mr696320a91.29.1797303272254;
        Mon, 14 Dec 2026 18:54:32 -0800 (PST)
X-Received: by 2002:a17:90b:580e:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9314974a4mr696275a91.29.1797303271491;
        Mon, 14 Dec 2026 18:54:31 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm715123a91.1.2026.12.14.18.54.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:54:31 -0800 (PST)
Message-ID: <8c7cc54a-1c8e-4848-9bdc-29c3a0b0015b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:54:20 +0800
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
Subject: Re: [PATCH v5 7/7] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        Yin Li <yin.li@oss.qualcomm.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-7-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204889@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b20abe8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RBFpwuCq0pBYVnijJb0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: wVfQhuNpe1b871UjY7Vc746Lho1vZEUw
X-Proofpoint-ORIG-GUID: wVfQhuNpe1b871UjY7Vc746Lho1vZEUw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXwNgG7fZearnx
 IfIQCD8qu8pApCAxjicFy2oEQ/P86Oy2xQxRXe2c7naR7GyIX5t2+0pRLvnOrjAUNkTQv6+SiED
 /r1OPZM+Xe0TjpASZfUvw7kuKpNTYYh6QS8DbOJI1tIHMAahkfz2Y43p7932Sam9qdGzLdBw2W9
 5Xr9QdmrxsDajDacurEFTRLL3GNs+6z0Qlk/dzxXvAHYIw+1DCaAA8O+1LS53aJPeMTtCZin5QR
 90i84wYSBJesKZMHdD+nO7UzaNv9YpSsZ5RlWiPIXFWEPZgSx8ruWIfISVQH/UKIQBRRRx7uXFb
 Kl2vT8NtbqgqdjfrHdhfbCtur2dU5Maha+er9HemSxPpuqw3Uk9I35DanJXcgzETurd0Sw9g1jw
 HQguUTS6+QuJlbkZ7m1vRIRDaaNj/UxS4Egqo1n+g23GwfYzaXTMADGdvpoN5eKWc3fAmFF1qAj
 /U+iaFD9s7NU+gM4k/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXyKJB4eE8mG0z
 xE43h3Ok6W1u0i/vetYJxETScOIPjiP+TLhDWekRYTzf0lLeKNfjAoI1J2bnmFJtb8xP3ItDKRf
 CN2v94k//5z2uOOjEoSqIiQeJW5KkBU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150011



On 11/9/2026 7:43 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: nord: undocumented qcom,nord-l2-cache
>    compatible string
> --
> 

The v6 adds a dedicated Devicetree binding for "qcom,nord-l2-cache" 
before the Nord DTS patch. The binding documents the MMIO window and 
address translation and references the generic Arm MPAM MSC binding for 
the msc@0 child node.

The v6 DTS patch also moves reg and ranges immediately after compatible
in all three L2 cache nodes.

Thanks,
Yin


> commit 945c2648afac411c203b55a624505e915359df08
> Author: Yin Li <yin.li@oss.qualcomm.com>
> 
> arm64: dts: qcom: nord: Add MPAM MSC nodes for the L2 caches
> 
> This commit moves the L2 cache nodes out of the CPU nodes to the root node
> and adds child MPAM MSC device nodes under each L2 cache.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
>> index fdbe290350ddd..285c6a3e5cb7d 100644
>> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> 
> [ ... ]
> 
>> @@ -907,6 +889,60 @@ dump_mem: mem-dump-region {
>>   		};
>>   	};
>>   
>> +	l2_0: cache@19870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x19870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x19870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_10000: cache@1a870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1a870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1a870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
>> +
>> +	l2_20000: cache@1b870000 {
>> +		compatible = "qcom,nord-l2-cache", "cache";
>> +		cache-level = <2>;
>> +		cache-unified;
>> +		cache-size = <0xc00000>;
>> +		reg = <0x0 0x1b870000 0x0 0x2000>;
>> +		ranges = <0x0 0x0 0x1b870000 0x2000>;
>> +
>> +		#address-cells = <1>;
>> +		#size-cells = <1>;
>> +
>> +		msc@0 {
>> +			compatible = "arm,mpam-msc";
>> +			reg = <0x0 0x2000>;
>> +			arm,not-ready-us = <1>;
>> +		};
>> +	};
> 
> [Severity: Low]
> Is a Devicetree binding schema missing for "qcom,nord-l2-cache"?
> 
> "qcom,nord-l2-cache" is not documented under
> Documentation/devicetree/bindings/, and the generic schemas/cache.yaml in
> dtschema only matches const "cache" with additionalProperties: false, which
> rejects reg, ranges, #address-cells, #size-cells, and the child msc@0 node.
> As a result, both checkpatch.pl and make dtbs_check fail validation on the
> l2_0, l2_10000, and l2_20000 nodes.
> 
> Also, per Documentation/devicetree/bindings/dts-coding-style.rst, reg and
> ranges should be placed immediately after compatible, before cache-level,
> cache-unified, and cache-size.
> 

-- 
Thx and BRs,
Yin

