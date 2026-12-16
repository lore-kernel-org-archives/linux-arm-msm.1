Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385533;
	b=URsmxiVTVA+XvWSIFl/TJ22XPl0do121Co0tkAIKMRWUuyaR/SBGJ+AgyIzLzVPlS+3X
	 T1XdTFsXhpGVYxQOu8jfwb1AG+6Kb42RlI/xZ1XVNzyeMFoo/wmoWCPDAqaeO122KCnY0
	 xZUdv1Gx4Q51JCT17HjXdTtrLCZybyYu2uW2CRS9biRVGQEEo8UxX+/dRYydhgsC2vq/0
	 tiGjV+LnzN8F/iwb2djcX1yhOSgu1+9TV307gtWxdVVQSERbkAL+90gpAEotw/c/+poHq
	 G21h+GH1x3IhHNbUumUoBNJdNbJFxmCZiywgKjMPnDTcy19Wpx6rw13Ik9He63rNQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
	b=EU7UdVF2PB2A+zs93CW4OOflvGv73zWc/kgaeLgTV6k8PRMxAdjno7utNAvyyl1w1vll
	 4WRFgZl2rvleG+V53HF2YpwdpI6Tn9nuesWmAUB7ZnqsL4AZXmam5pW0fwHoHbwco9VN5
	 IUBkMpkpJuGQRUpI+GYilmhjKNjele/o6eSBZetQcVIzOKxYc5SeryVSuBRoH4FvN8LKU
	 Dwr177qI7pniFrBNa0Vp01yjHTmWH+c173Vh646kyIl0ipY4tqbqsddjv1WOF8dw+5Tn+
	 PO/GGYfab+jlkQ++J38/akga7s/NqaYS43FfDcbIae6tukl44M/ssU7C1G/WnsdrnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbIrl1nT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D686606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D686606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbIrl1nT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b4xe2939592
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=; b=SJNVyBIQowjJFvbc
	UzzjeMMfi8lucnY28ZzSn4AIgr2BCyzsl6x3Ry+FnpL/A4vBwxE5S3TYJAwIqZTR
	CASsiC6O7IrsRNfKfvyTwFv5vGEdRix3ht13NSuOqpOB1mQF1EJxZ2HhyYMEVs1K
	OhcDhREzNX7Vbg93aRAVC9pONjJnrqUG0QbQ5A5ExCSTkgj9KiCZAckQ1fAQesyf
	rfn7L6PsqNqr+20tjjrDCMFVa+JHLPCQiy6fu4cR3rA3orN8pbZCmafaGb+j0XiJ
	mMLBewrsxwYgMt60g8p9XC3PuCTbzz/+4sE9AlyHlTaDyIsH20jSFuD4GZk4sHQU
	J+78Pg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f1b5u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:45:29 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1906142b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797385529; x=1797990329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=MbIrl1nTZj0fH5pkmkrKgk/aTWjGuOE/qapnhvB9mzcce0qnztpcV7wZdgGZkx+SxJ
         D0UV30FmuFqB100sfksqI1Xiu5Wthq69lmYgphgMH4yn+YuNV9AUnOlCyEV8U8ST1izd
         IWSoaFhzi9ffGFlL95b3Iq8oLLcJ6k2PhNxEIDvY5QgIQTGPzgOufUIHYEbCg6qpmfoN
         PVoybC7hKRsSnYYaDqUDkDmm2/F5XGJeMnZaqoV52LXr/OzLimNW88sSYK+oWZsjs6ik
         hMYL50mTCViwZHQA0S9z8NxgEGFoBoY/9xXfZfLkC1v9rcwpzC+yXgBSDJYF7Z0pfT4a
         pLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385529; x=1797990329;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=BOT7soWkf6By5WoT6iQ3kzEAGd5EtiLZhM8NJZ4pFjSdP5scDvyHjc565oIRVEtYQT
         zw1PaG2TuFDp95gm5ng8oYd7un67Cq4iXAxQTlFA7+0fWCTsAeKLPP3DV3Fp/30CeCuL
         +CAdwHIuxmPcUSt/SCRW1CEW5+6cv+LWrxXBMvSn0W+frAVu8yVALthp1wpuvL7kd9vP
         dmBT/j09a/ZTT9tyxuWMGuRLTj60tyXhVTW58sL2hOjR2OOyFwfGEzIHMa9/l4UW0E8P
         L/cNtPAoni/YFr02mLizNLnSXnIMDkJk6NrVUT20y7dQM/9N04jCX8MJs+kbVQ3hA0WP
         r8Zw==
X-Forwarded-Encrypted: i=1; AL+hErElffVrGwvdg8WwkZMVDk1uykZ4fvZbWKVWgHNx8kmieSS1btIVQcgVg/0EElwIWQGAQ0JZdMRJ8lPZKAgC@vger.kernel.org
X-Gm-Message-State: AB4q+uHSvuF/eL77XLgHntwpeLCZeq5HS1i5UsbhOPDyVNawm4/337b5
	rJ3SO+BNnacgN+om4hjQK2B+nA27PIsJMSUTGPw1+2VYZ+GlSus+sNQr82lqhQq8KoE8qNIakcT
	8t8927SZuQ5uY/aSpYKHEvmoYO7ns1abU6GNIJfkcvBPagEufhlltuKWgXdNzKaNpIqLP
X-Gm-Gg: AZFdTZdRRiCKFAhsnl4lqYgMqTcESTCrOIT4+elBEFp+rc3JDTVHYaxJurOVBCIuNC6
	oYTNp5dQPJEC7ihFHTqRNvc1/4Qyd3Evs4FomBJ055KOMir/TUPeXX1M22jeQCN0CLHMdyYyUdZ
	EDuoMueFFdpWt4RVvwZMG/HbdXNewmoBvy3fa3rG0p6qaZv2dtNoeBgLbrZNRwDu1HrCcQRMyHc
	BrEVmhKs59e28xwkOwjuJ1EoLePXsXIdIrr0GdWvrbVTdhjpooFIgPqXQpIhEAc8Dh1n94J8WJM
	vpVZ8uddj9AUctrXJRP4MESaWOqDraAUhBwQRGucsz0snpjao2qQGyEvX25JDQA3GJzLVvthby1
	A0cwG7uyVyiLtj5TKV1abTmLS9ZP1PVGxMM+V4IWwFrbdeyaYa5qLIg/o8cYilIEFNIhAGUEE3Z
	wUTV8f7QBWNRWn3uPa9ZeFcYDNP73Fyuof8w==
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608672b3a.6.1797385529001;
        Tue, 15 Dec 2026 17:45:29 -0800 (PST)
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608649b3a.6.1797385528430;
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Received: from [10.133.33.82] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3411831b3a.22.2026.12.15.17.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Message-ID: <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 09:45:18 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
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
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: wpdhQLRkOwZ7N8srdeOfuCXg4fK9Axxa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX//x7NMpHsR8X
 hkn/ItvISsHzUMlCbd9wm7ivXfHkJgIXIzGcXFiaflU7GN8p5D/xQmD14IDYnkFDgyhuvBxdnDi
 XE0QN+Q0XjtgY73Dux15695mjqwjSIZz9kaGbZRWOIKU/pZGabKvEFkIRfWczZ8+7wCRU9hW23k
 E+Q1Kx0mKWWznymZmvvMQQgj+GJda/kj1ui7iFeTjhjA0wTWBw+hUfQaHX1ITyewuqGIPht/S57
 qBfm+6POoYjSxe+SxvGoDiwO9QXYL/tIeveD8/eUeCS3KtIf5E9ind6hrT1fnVP13SyEvYoUX3w
 4rrxJcgZw8Qe/PS+0GqxLH/kR4DuyaZcosJGCcSxSNJmer5L81fooSyrQq12VYtuAcAE/yCJ6LR
 z5Yi2Z0xaSPb4bG9zXSpUsW4oPnQvz6x62hFlDmbxcTA37SxipbCbOMQrbHdZBpRmrvSfvcfui+
 ptLNpPLwnT7JcHpM9JQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfXw9p5Vv0xmtJt
 ml/WA1p5w12EEdjHjvfKOun8v8aBqb6Y1RNBwO+6Tep6Gr1hO+K6xsn7gi3vSaEd8VkUnV519hv
 EVPpOZoebkCuBmBeqnmJW/isL44zFe0=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21ed39 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=auk_UbF8516wwjIPHRUA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: wpdhQLRkOwZ7N8srdeOfuCXg4fK9Axxa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160006



On 12/15/2026 6:57 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 14/12/2026 14:55, Yin Li wrote:
>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>
>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>> cannot be probed yet.
>>
>> Add support to discover memory-controller MSCs from the device tree:
>> derive the component id from the NUMA node and create a 'memory' class
>> RIS, and treat a memory parent as accessible from all CPUs.
>>
>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>> [ morse: split out of a bigger patch, added affinity piece ]
>> Signed-off-by: James Morse <james.morse@arm.com>
>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>    for component_id and compare against ~0U; drop the arm,mpam-memory
>>    handling (a phandle to an external memory node), unsupported by
>>    arm,mpam-msc.yaml ]
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>> ---
>>   drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>   1 file changed, 29 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index bc8d45a3a392..51cb7e691e1a 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   				  u8 ris_idx)
>>   {
>>   	int err = 0;
>> -	u32 level = 0;
>> -	u32 cache_id;
>> +	u32 class_id = 0;
>> +	u32 component_id = 0;
>>   	struct device *dev = &msc->pdev->dev;
>> +	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>   	struct device_node *cache __free(device_node) = NULL;
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>> +		type = MPAM_CLASS_MEMORY;
>>   	} else {
>> -		/* For now, only caches are supported */
>> -		cache = NULL;
>> -		return err;
>> -	}
>> -
>> -	err = of_property_read_u32(cache, "cache-level", &level);
>> -	if (err) {
>> -		dev_err_once(dev, "Failed to read cache-level\n");
>> +		/*
>> +		 * For now, only caches and memory controllers are
>> +		 * supported.
>> +		 */
>>   		return err;
>>   	}
>>   
>> -	cache_id = cache_of_calculate_id(cache);
>> -	if (cache_id == ~0U) {
>> -		dev_err_once(dev, "Failed to calculate cache-id\n");
>> -		return -ENOENT;
>> +	/* Determine the class and component ids, based on type. */
>> +	if (type == MPAM_CLASS_CACHE) {
>> +		err = of_property_read_u32(cache, "cache-level", &class_id);
>> +		if (err) {
>> +			dev_err_once(dev, "Failed to read cache-level\n");
>> +			return err;
>> +		}
>> +		component_id = cache_of_calculate_id(cache);
>> +		if (component_id == ~0U) {
>> +			dev_err_once(dev, "Failed to calculate cache-id\n");
>> +			return -ENOENT;
>> +		}
>> +	} else if (type == MPAM_CLASS_MEMORY) {
>> +		err = of_node_to_nid(np);
>> +		component_id = (err == NUMA_NO_NODE) ? 0 : err;
>> +		class_id = MPAM_CLASS_ID_DEFAULT;
>>   	}
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
>>   
>>   static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
> 
> How does this work? I thought you were allowing the memory MSC to be at root level.
> 

Hi Ben,

Yes, this series supports memory-controller MSCs only as direct children 
of the DT root, as shown in the binding example. The existing root-level 
path in update_msc_accessibility() handles them, so they never reach 
this branch.

I missed the "memory" parent check. I'll drop it in v7.

Thanks,
Yin

> Thanks,
> 
> Ben
> 
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
>>
> 

-- 
Thx and BRs,
Yin

