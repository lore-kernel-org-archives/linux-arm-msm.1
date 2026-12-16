Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427659;
	b=fP1K3B9bTBQuOenK6pF4gfxSGLtjlIJO4VljCLxozpuyGC6aIogOcxekIPmPLT21IcXh
	 f2EvEfHRqWHTtKQWILgOnDTuyITc8VOC2AdSmnwYYe4NmODdmJfM2Cx3PbbhqUotqYhsc
	 FZiuYyZvDbDWUZsKOjEe04yRH/abjgOJwGLJTe1+8R8ftGyQkDOYgDo68YD4r5gvZbTVB
	 BZR0LIasfqzWdercR5N/st8YsnKnC79ujWpj5VwA0l411dXSoEaK8aYAutSc8xwyew8vC
	 1ZfubvXrvxy04i/JMR2zS5vwI52yplzaoRRrDJepAweLgkWTNi+TXaA1aqKJChPT6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
	b=wNs+7La62qp/aOtkR7aFhHJ1A8d9wtUD8IfiophSjb+637hsLsfsS/i6Ye3gfyjArI22
	 fRWEL/K5iD3pfansjd/GWIHToHkoGqhg8gig4pzi6L8X826U0RLCJNXNxQdsB4WGGlqt6
	 ITcLLw68XKPQZJQeTXTfS2Trwmh57WQCndMSrQcDqqovMrfHwJxE3KO6GVSiIIWLe/LK2
	 X2nPBj3roz01v4d+X1mfAdlqg4DsZ79jTqQgpJD6MEobKfpWXVotl2ISPvrZnnSMeWgz7
	 ms/sRnsUBDdmq5zbZPJlQEtlausJd+Q31/LWszhkYrqCVESyxif7JhKtkWykcTbghsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKMVq+KF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5as1TY4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A852E606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A852E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKMVq+KF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M5as1TY4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbKun1405496
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:27:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=; b=AKMVq+KFt6qDnUFr
	CWYVSlxOb8mxSH+fTu9JtoU0sItAcPGwCLpDbfCnyPhnkgn4XrivwrJCFttMarSf
	whR6f424CI17kzgzPnrF9Syj0sCzOPkzgjvx1wRMCPzd2Dkw7rLGjq/ZN2mP1+3a
	gG1CuPdJ01JE9yPwnP6BNxPLqiSWe2FA0UJahjI8AR9d7xCFbB64fYrIUJ8oqWwA
	D5z5w4djmmRdYBLKfbF8SZYmbwLqVEL+bIMz+TpS24pefgv+6/zEZVv3QlvTP+83
	/Uyo3cIbG1HLTxcm4ueQsPRjyL2psC/9KX2f5Tf4ae2HED4s1qqMVT54ZQQAJ8px
	SBAKLg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bwsb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:27:37 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so1635415a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427657; x=1798032457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
        b=M5as1TY4guj9nf8AMrJ1VECTrQc/6xNXbvjOQtpFPyBB1vX6L1Wc4L1XJF+2bw0JBe
         NWb6Imdjy6KfwL61J6gVSqmqUD9igacdTjEwR7Vmp3zwQIW0ispW9ZfYfZpqdXYzbMf8
         z5I6NQSMBWWXXEtOCiR4e0V+86JfRjTfEOitGS9M46X2CYf4SS4nXLAy3TDLuMol0hsN
         Jfw3PHzFJOvRXAQjEy3CjA9CdwMNmZQTNN7+8Mzsnnjbhuvt7RHdNT/va2+Ql3orsprE
         KHIeqMej1Ecp6eEoK+j2hxJjqAtnlpJU6XWWC9MW6QvQBITIYF/0QlDVhtmV0x3O7oZj
         4X2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427657; x=1798032457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1UU7UiCcMzUsIgLW3ooSzEUPyCPpjr1+z+hkpMeC/0=;
        b=hXjgTDsaC+U+06rsRbWb3IzZyCTy0yC//oJTjZGPuH1NEMfoRWVfV3VlzCjVdb/0La
         RgdcTYbFhvP3NBgJZQbZq+eLIolqQdJviUrqlUtDYhYjwACwqRrLLtuunXaJVN2zHZ0Z
         Y1CXxnUmle8Q81wMTelbsnNpQM9RqDq4ZydYppSnazyxrL3FSogT33W8+WStDf3imtDn
         mJy37wjhkFS6MJz8vu3UGzXc0aIU44QGJkQjFjLsGVIxq2bvaKhWMov9Y7nazclsO832
         N6I/4WnG0CjivTDszGYtqm+Am8iQx5lfWpNj0vR+uR2wj2XjLZNSyUpDfPSyRaBGjo7n
         sTag==
X-Gm-Message-State: AB4q+uHR8/G+Iynm4SIHNnAFolOqy1Sa3jtpAZsGLrbkhKjlTTzZHYbq
	1yuJ+u23ArOyzm9zAslnD4WAhUy7qooNF0VjR5wyk4AMQNZdgMMzX9jNpt7i+LOmmabC00FODZ/
	0Be5GpKWNLc2NeoAY5OiUUHWUgtkoxn3yQOP31MqGowaeR/4kaZ2GvzmfEVRmhzASGZvE
X-Gm-Gg: AZFdTZcr51HriIY3LqJkLLr/8L8zbt7jZy7nYwhCbLRkpZI1cystJn0UhrYJIB97Ee+
	vj2IoQE7l1PsEP9upimULopVTrsG1S6OyUsjDDEeiM9guDDtZamQOld917EZlc26fxCYAJyb0Oi
	tbJMeCngeuZBIeF3WPLfeFhnhNqqS6cECqIb1NafMWuieyLyhlJhUQ0tvOrArAPpAtoxZz495p5
	Urbry6b8lNbm08gU8I6E1whsdJwlphmJ8m/V4gzzCH6PhE7+fOKrZucPXUtYMwwteWFZKGXofQ5
	GAbntbOTznTQvSdDjIjprOHlh+KVtKwTPRkBgV0QJSvtEexOaFgnYXWdl1H6H9yxkmDl2b421NM
	ZIWBqAbHR2L9viy0tz+TaynugNZ/7E3Um+5x/zBasWO/hOZR9XfwtSCFd65hNYD45tCfrwFv9dB
	nazQnjHn1eC++LBGTSGA==
X-Received: by 2002:a05:6300:210b:b0:41c:4cea:f06 with SMTP id adf61e73a8af0-4285fc9ce2cmr2364182637.51.1797427657167;
        Wed, 16 Dec 2026 05:27:37 -0800 (PST)
X-Received: by 2002:a05:6300:210b:b0:41c:4cea:f06 with SMTP id adf61e73a8af0-4285fc9ce2cmr2364148637.51.1797427656490;
        Wed, 16 Dec 2026 05:27:36 -0800 (PST)
Received: from [192.168.2.4] ([183.83.173.126])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm2701752a12.9.2026.12.16.05.27.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:27:36 -0800 (PST)
Message-ID: <4361bbfe-3354-47a5-a4e7-f7c3ac2fc1e2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:57:28 +0530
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX5ZnNoluAa/gL
 UpFtlBAvMxW8AN3BuZTR5luGnqud2TyI2MYTzPlLl3LodnroRQkiKmZ0KcatuLn2VOUc238qQvK
 PCtx6Q9ZEMbWW5lak0XlevYOYhVqIfU=
X-Proofpoint-GUID: EaTnK-weqgH_TznNfReu-NE-Ho1q4zxK
X-Proofpoint-ORIG-GUID: EaTnK-weqgH_TznNfReu-NE-Ho1q4zxK
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2291c9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Vr6TMahvwDGgwkmHNE6+8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=wg2axTnUDG2IPDjIJY4A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX4PT/W9Zy5FnE
 vxB37VrlpIa4pwBeXfxnwsHMBH8YE6tTWcLeGk1L2hlUcLmhgV+YYxCaLg2TuP0EYnTKncRVwAs
 Ba/X8cueLG6nHgxjHNst4Cv54oag9knXzIDy9F3+KlC5B0isdKjSM4kxkryZbhyexDzFcA6OVkY
 3gdpNq7QWFUObzoDgcuCIecV9ffEV82U2qy1Oms0YGTSrCvYYBg616ntA0qAA2SBPtB7Yy1V7i2
 qkiB2Sa7b5hlNLo8rH40Td2k2QsAh/G9ksfQkF7Qz7UVYXRQVVHq3dnOPZdyQ40X6OdIlKTEGx7
 HOj6NJ8uG6BtMwpCcJjpPP1ryZw25+DxO5//C8nc2g1hDrooktlEMaQn783tVscekGsC5YwRFdn
 TQBNkFkb8gdQA+I+Gk4MepuwIQ8sIkq4OddCtjCTWQBinU0uEm6f2a8/ggumEDl8qd+Y/XuGsEk
 Fg9P9QV4IVfsrq2uZvQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

Hi Krzysztof,

On 12/16/2026 1:13 PM, Krzysztof Kozlowski wrote:
> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>> that provides power monitoring and limiting capabilities for various
>> power domains in Qualcomm SoCs.
>>
>> SPEL enforces power consumption limits to prevent thermal overload,
>> maintain system stability, and comply with platform power budgets.
>> It provides:
>> - Hardware-enforced power capping with configurable power limits
>> - Time window controls for power averaging
>> - Energy counter monitoring for each power domain
>> - Automatic throttling when power limits are exceeded
>>
>> The hardware supports multiple power domains including system (SYS), SoC,
>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>> energy monitoring. Configurable power limits are currently supported on the
>> SYS and SoC domains.
>>
>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
> 
> Drop both.

ACK

Thanks,
Manaf
> 
> Please drop the tag, this did not happen. In the future, please add only
> applicable tags. Otherwise share how this code was executed and tested
> on the actual hardware (make process, like building code, is obviously
> not testing).
> 
> 
> Best regards,
> Krzysztof

