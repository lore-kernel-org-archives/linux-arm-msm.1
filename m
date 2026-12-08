Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720638;
	b=RCAU39ZykqMrAljqpUjQZkpkZP0a8hCwXEgBc9Qz76BTgsa5LZBu1Fd//2VzdWvbJBy9
	 6WzOlWsadGnTGDNr69o2/ZmG6/jctwmVwIUlN2WCSAGV5U134LyiYNOatYgFpiVHY1OvQ
	 bHwG3ZBrRlkVqj9+0KCdOXWKkhXGWc6ARRtVtgAjVCqyRMTNBZr6fzvsSOEU2rHZ3mMOs
	 lcMOkHpqkyB6WEHw/0BCjKEaa/et+/V1IyyempS5wZlFzbu7XZgjCv9bLlEsjIEZ4Gc9Q
	 jw8kxl4TqwBJCxiwgNdLDHZwuLf230MX+ZdKI62LD3FWonfc8DFP9RVnypzXuH6Yv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
	b=R/HruvQdqHWc126o0XrmCzz3fsy723nfjdZrgqaGDpjIueu+47ffhmCEy+wvS0NvnRkd
	 FEodGPQteOtgfUEd8JVFltlNQRhTpCRaj5u39tKNcA6ANoSytCnNyZi5HHOGYzspBPbXM
	 5ccOu104iEDJ/OBb1KxD4/YpZ8YVqCneS3RdNSjGJLJPId8COL/7H8gCWJQ8613CXhAEI
	 UOGBDNoRvz5pYqcCTaIsyZBBaSTJnokf0jw/rw4G0asLyEsv0v+U5gbsaO6M4jxuPAkhv
	 DCCKz5oM4xj32PL8wnahuhoOciF6WsducG7AHC0cGZuZIUszUGvkI6honKiTBp54Nng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FF4606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FF4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dpmrb5s5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VysjXxqU
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GhBs135951
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:03:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=; b=dpmrb5s5NRtxALX3
	s+LD2Mc8fKiiYEDIaJwHrtZqr6mZlgjEiiAY4GU3uT9s+ylFyZ3KKxR9Kq2wibYi
	muKIXJoYkYpnSSIGl0yQ4XXjDgOJSPSEcy/A+VR7I04aPanEn60lGy22AX5LmuVi
	aLpMhsXYazeYaAb80pVw8wLxSRAto1tfzHGTcOn2osWSAeM5SHetm4xnTcX3iACy
	Yk2rz4KUp9Y+5wcPl1GYdThhCNqd2a9kmKkVV5FNNIi/P0uroh9Pufs6X/PAw0sB
	3g+cP1uAw+EEF65XssT5g/hAI7XzTOxL0mgJ0cUD+PcSaRqU2HSdIcPz0HEyTChX
	L1EmXA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee8905sn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:03:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so4611775a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720636; x=1797325436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=VysjXxqUgHlSFzLpdcW54TSzkODRpUeTVvaTyPYkzvcHmLcPNRRmLXfS3pRC8hQvUC
         8EFI9wbvLJJhbRVFJ+fC/I5o7AYtaqcWQSwFjKEReWawP1fFY0CMN+p5NL8UwupcoKk7
         9m5+XkCAsFLHOpA5kxIVCNB8UI76FQaK08VrQ35GPy0XJLWiVQgITOS+IeqtFqiXJl2A
         UbYuRUF8xkEyygSo8IQOnYCSV4bnsby6PDMqWresgnlQXvXWp08VN8qu15syRAPSc1ay
         GsZVEH26FcYXf8pjE9H3SUgygrdAdFnpJxVHVQ+7CnKGF9HeYVa/p46pR3EsWNaUP6Uc
         pipw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720636; x=1797325436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36gFvC8k/1sz/ugj6hBBSkJvD2aI9kEWFD8x2h5UPck=;
        b=X0Rqz/yn8uwTm6ZzEiAqImA1sW5AJ0sqiMMVJTTFVbUifDFTkC821ZbBdTQmjdpkEZ
         Rd/E2521sEm4CGO6L6rQpEkXVL1G98ITmebYr3442mcxqskc7WdzVsboszscxnM5xkEB
         GurEoB+P3rYdQr2UQslfiO+gsqtX+WDxVB/fCJzWO69ORHyjG9s1fGSx7UADzXLAT+F9
         Bzt9c9y8DHZFdzITBY+Y3x3lYm774xcttrvAEOumwoRF4hBQOfBVWaUQtOvw6TKT2ajZ
         LJrrUgX0o/b1WAgUyTXh4FEWOjM2NBe4VdF1NCHvG45npI4hMUwF1McJc0N7XZOqsFaz
         Hb5Q==
X-Forwarded-Encrypted: i=1; AL+hErHt4G46tEDYZXbYg1DMJPsidt8cUXt1P49WYYWvQbNgTvZhVfXRnX0pU74D6DfX8dcTxiV3L7NbqPGhax6J@vger.kernel.org
X-Gm-Message-State: AB4q+uHuZFkqLyjUybGGxq1bGKQw1ERNNv/Kn22RHzth530v/eW231NL
	XXh4G7373Kedb0s5i7M2Ai4HKgTlUKFzd5zyibyO0oN61WMeeetP0JcOIA9tM0NzM/HiNWQdMX+
	x5fScbpnnOPAZ0bOlcWJ1JPpoco+PvO4ETDLavHA/sS0YCVZ6qfvo4MrNAywi9f8pqkDb
X-Gm-Gg: AZFdTZcX/WWqjMLTOWbMlTXqzf7F8+t0CWCtmiO34paIoZDJbQ/geu576o3JjJhCidA
	02cmcbsPER+VNL49LVRRR9OWYgRf9qpEbZGkBPy5E29I6ZVZSK7vEMImsoYvTMlyu+07Ro7o0Uv
	AbV5lzgWZM/c8LoXSLABvaM4jSnPfetiguPNHfikZbs/u2YIzL2IxmmLUkHTUXI6WUv0/RvOP1g
	d5p9btz5574RNGZO4hYfMLOldROXoSjYzdFH6k0lgIAt8+f5Qi2f7VYzMRgONKo4qTuNzlYPmbX
	w0+kX2A5RwaBlZTcIBMmeT9niAIycbO1c9NgWUvVSwizYI/OJpeAqDNdqbOM7gRYkqor3YqH0y8
	e3D8/ARSPwJxLYoETf1vi7VH3F2r98ZurtTSxwqdFYp4v7Srrqh+PG/WAF2VvC4p5yal3p317Sp
	jYXtk=
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820056a91.50.1796720636020;
        Tue, 08 Dec 2026 01:03:56 -0800 (PST)
X-Received: by 2002:a17:90b:3983:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b5e0697d30mr12820032a91.50.1796720635568;
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Received: from [10.218.31.125] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3144386a91.9.2026.12.08.01.03.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:03:55 -0800 (PST)
Message-ID: <d7ca4c6b-e829-42bd-abde-78c90e2d1216@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:33:48 +0530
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
Subject: Re: [PATCH v3 0/6] ICE: Enable runtime PM support and fixes
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4SKCRLIBBE9p0v9aoYJomWP-Zfy38lnV
X-Proofpoint-ORIG-GUID: 4SKCRLIBBE9p0v9aoYJomWP-Zfy38lnV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX6odcFn25MuuA
 BcFfhh40l3vP4k0yxAaiSo7HJEsWFZJU3Oro4OyaeWI09jK1DHPITF4jY6HpW8ScXqK5p52lRHS
 Dqqs8GHIbO2N/tiqt+tIynC0v+LpwN7D+8CsrgNIXZvWuQKvqH6RsmAK060a1yOamGTHVWhnlzN
 ayXyrWIsxIecyc4FoJTNACv4lFThf+vkmM8/EpZuoYyL4sTIqlLzkgDCUHoCbZPscjmTR5QO2x8
 D3l9VY8hARxfF/9k2Q+hyI6jO42JvhABSYBhpxu4ZNPROkwMLbs0Q3uCVMseZuRHkku3xvp2lvN
 YL3wADRkYxeBDVwg5MQxdSjz5whq+EEpVnA6z8R5S7rNuAmG+0DFvMd7jDTaaNjRwDk5u5ExKhC
 I/5YDTMs7uR6D3/LGa0E/kHs8UwxUcorXY/xh+Y0Rf4+tKmAUlgi10luO02bPBFFkZMT05/XT1D
 sfjdSeLqnKK+5FWFpmQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17c7fd cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jNo4SiIz331UeuKwWMIA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX929dYW4kc+Ml
 Hs5ARADy1JkFk7HRBctDKGQCNYH8P4vxte1+CbRrqUFAjaXTtFvoTkscudIMCkne5KsDo7CkpoI
 O5XesbS8N1Evkgf6NVNItBVSeTHXtNI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

On 03-12-2026 17:52, Kuldeep Singh wrote:
> This series fixes ICE initialization sequence where ICE is modeled as a
> standalone device and referenced by storage controllers through
> qcom,ice.
> 
> Currently, ICE driver enables clocks during probe and keeps them
> prepared after probe completes. This keeps the ICE clock voted and
> hence, any key programming call from blk-crypto succeed even when
> storage driver don't have valid ice instance.
> 
> Add runtime PM for ice and link with storage consumer so that PM core
> will take care of calling ice suspend/resume sequence. Post that there
> will be no consumers of exported ice resume/suspend APIs and hence, drop
> them too.
> 
> While implementing runtime PM on ice, I noticed couple of other issues
> like core clk left enabled on failures of iface clock enablement, and
> require polling to complete hwkm bist tests. Make these fixes along-with
> this series.
> 
> The sequencing bug i noticed in initial versions is fixed with
> device_link_add as ice clocks are necessarily on when storage is runtime
> active.
> 
> =====================
> Merge strategy
> =====================
> There are fixes in storage drivers(sdhci-msm.c and ufs-qcom.c) alongwith
> ice driver so better to merge from soc tree with ACK from relevant
> maintainers.
> 
> Validation:
> - Standard and wrapped keys
> - Hibernation sequence
> 
> Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

Hi,

I am noticing ice is becoming difficult to maintain/support 2
implementations i.e legacy and "qcom,ice" standalone.

As per current behavior:
(1): For legacy ice,
1. ice clocks are controlled by storage consumer.
2. With CONFIG_PM=y, storage suspend/resume inherently calls ice
suspend/resume.
3. With CONFIG_PM=n, ice clocks are always enabled.
4. ufs/sdhc ice is part of storage DT node itself and hence, enabled as
per ufs/sdhc enablement status.

(2): For standalone implementation(i.e qcom,ice):
1. ice platform owns the instance and provide to storage consumer on
request(devm_of_qcom_ice_get)
2. With CONFIG_PM=y, storage consumer controls ice suspend/resume.
3. With CONFIG_PM=n, ice clocks are always on after probe
4. For UFS only board and sdhc_ice being enabled default, keeps sdhc_ice
clocks always on after probe too running into power compliance failures.

Introducing runtime PM in ice for standalone(2.4 mainly) in this series
is breaking legacy implementation(check sashiko comments) and keeping
two implementations for ice and *managing* them is becoming a burden.

I see 2 options to fix 2.4(which is imposing the major challenge):
1. Selectively enable qcom_ice instance for ufs/sdhc in board dts rather
than making ice default available for both storages.
2. Drop legacy implementation and adapt qcom,ice implementation in DT
and keep driver changes to support legacy ice for backward compatibility.

1 in above is quick to implement and was already proposed here too[1]
but suggestion was to keep ice enable default and disable clocks after
probe.

To achieve 2 in above, it's one time effort to migrate existing legacy
ice DT users to standalone implementation but will make life easier and
have same implementation for all the ice consumers.
If not missing any caveat considering backward compatibility(old dtb +
new kernel, new kernel+new dtb), then I'd prefer option 2 otherwise
option 1 is straightforward.

Any thoughts?

[1]
https://lore.kernel.org/linux-arm-msm/20260629-ice_emmc_support-v8-0-1a26e1717b85@oss.qualcomm.com/

-- 
Regards
Kuldeep

