Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645906;
	b=5H5cNXDRtBzmbsYB2mYRiQvhF6z0kWWx2geirpgLR5NYxlyWH6ZJNKXoqo01B+gyGqfI
	 rT4UwgFFfw0TZkyejzICkGa0lmKkAiJZul9jShlQr90i5GUo1jmGlXrRAWFYjyw/zxQN3
	 0eKpYfXA127peEqIw1lkqWF2yBZ9iH2jScjDbYn9SXunvk66janl/GzETX1UoVXAFq+5l
	 dZPeZs0ecw9wECB8w2CWKR0PYtOJlxitkS6cfrmD4GFA3D/NmDQSgmGBJNrfbfwZzejO1
	 viCzNLFPLeuvo7aBbg0FPGxVDEvuk70NB6N3TZQyrPruucSVnndLJsYRmY4VqUwrg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
	b=LilPtB4OfMV9L/LnnMk58xWyUVxgYok+SMC6GGeFvDSow5qmtY7wU5E7+8QZ/fOOnBMx
	 EX3miBDux69HiCcqWgw8UPt4cF0Tusm7p/GdGuLEC8NAH+7FnMniNc6HtDt2otdqK/Ecq
	 sglci35Y3IJdzxHUheO0NywKhv/JpUi+m5tkuyHIyt9jymQYH+FGgIW9HFlW+4oB0Bgdw
	 o3JiMB0BJPqop1xzkjlRSI2K3Ywoci4/hqe631liy/yp8LBCxm3X2aTwb1F4jBtpoh+ci
	 fFJxCI1XtDpc5Pn9+xSlnfRnpK/WhFvZ5/vyHwR0t/SUKM8OXgHWjKDZ/XoxxivHbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7DjmNBS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMtgooRn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519B2606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 519B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7DjmNBS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DMtgooRn
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7B7rvl3530201
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:18:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=; b=c7DjmNBSG1ZoVyjs
	L+wGc7wmrwdzTXYXWnEPwKRP1GazP3wCCYOIXjRcOIsAq/99leVa9ELIaKSdNEoq
	JxWu52PW7LC4m+rZHYHAUR9V/m3j3Vg6WhL8RbOI+YPQcJud/5bxyS+Pb48PDKxu
	bLN1jQHxEJd0NgDQvaoIfEJ/Uo1fnuqRQRn34/xvF2DfQsKYB4mzEligEApS2ksE
	zn3KGR0ZkGQRJZmBSoKV9XCmW9pIEnyF7JezniQF/PhFy6H+wxfPKtxyz2w9ialM
	AFi2Ze7hLLZkCJkP1HCKOM1dFX0gnrtkGKm+O2OXW6iRJSqUVoJYwGGAeafp6zoQ
	7KqmmA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh08bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:18:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso6367011cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645903; x=1797250703; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
        b=DMtgooRnYnnZSqCNRoiZrdeNP6I3Kk9gM6hzwhQj/ztiDW9aoVL0+yqpMf9YUTeoPT
         deU8hAREFRwCNTAb01rsp2fgG7cithDcBrr2gwCHbn6cxuVkuKb3oO4ToYYRg8X6sD2p
         amq9o1g1qRT/MNsGlKGDgsJ1Q+vMgI8gd/FpguSNoEX1Vg7gDA9MDWGDWrz951rbgxMY
         ka5dD3gptB6jQIJ3Ln/sR6mV2tfii31jKPfh9eWcXWFPctg21Fs1Il7lyqgrreljqnx7
         Ngy5ezX8E7Oc4ebf96Wnhq3B2GH/bU7EEmxEhWyh+3M91II8DXav7jH+fhQYLplm5Ayr
         hEaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645903; x=1797250703;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjL9bSRlLAgEyboUj10eflPxytHpWRh1U7WxD82JURk=;
        b=lJ24deP03ZG4W5ZLa2HWwIJ1jhd6AsRRqKty6A1VbaWGfLO1Gu0hMZppeIVQfgEs5l
         Lcvoo30NCQiXwohkwjSSNEpPrRbVY8FPZgorSoaFiyMAHDH8kXjdO7I+zsWm3OWEJiRz
         MIYhue8pcXDsygJNVXZyLmEGYyJo0uHeNXtpHBGUs3eXOkr91usBeDABOw42A19n94x1
         ZDxfbUXXNuxjL6VWxF/mAvxQLju+a0O0tJgiHdM7gtx+Q/BZwXbx8c/EEAVL5bIxKwwp
         POhXkRB6pGl29GLUFOuNKwcw4xu4+fmfnZWP1FRsdZlFQ9OjeAITM9vDvDenUXvKZIoM
         BpCw==
X-Gm-Message-State: APuU4Z/Iktd35V3rin8GBiATegzEv9rhQTMdl/8RLJPcpi4m44fc9N2p
	7k0smHv1YoCZWe5En32mVKb/y4ffwhJAcKisIRpYpBT2/hACKCe7bkFH+QPhJPeKSo60XPpx+UI
	ZxqZemxMRjGx6hxKW51Y43JDVQjNE3ldmV5/PWKYk5vwO0VnbqH80QsJ80XJGR5qQ0S/q
X-Gm-Gg: AZFdTZffz0WZyBiDW8Vu+e5WvNPP/po6rQiNsbXro+bTjM8MsV6fP/voFbSwa7994pi
	mfrQghVY5cDQn5DYZmtz+sj740vwfVJ3c0oE5dta3XQ9kCUdn1aadlRFCL69XrCEZfToL/B1CLE
	jq1Vhd0uvsMLP4/bdwtAqjmiLKlGgaTwx0twX31b0Eo7tmgwcKPpk2gaNKpEUfNslE7NfoJDtdX
	PJ+Vktsh5XnLi2LSFB0ZfNi2EaWh9q967ltMw9aSnijCUGzABMbOxhqtcvGsXKtpAzbo0uWciTO
	YThni2cfy7VsQQ4vdusJDVsO7/HYNpE6AG/tOPZZ6TQMurAoOV4yv/ikv235IP8rf/I0lMxwqX2
	TqQJedoHrTO2JNkcw6KDyoZ5mc2WNW4PRCOOO/y/G3Opl78DtioX0YmTqlt4iaRZk7xHEow==
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr116536031cf.3.1796645903514;
        Mon, 07 Dec 2026 04:18:23 -0800 (PST)
X-Received: by 2002:ac8:6891:0:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e460abd90mr116535621cf.3.1796645903063;
        Mon, 07 Dec 2026 04:18:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b37fd01sm422523666b.16.2026.12.07.04.18.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:18:22 -0800 (PST)
Message-ID: <c7abf69f-eab2-45a5-9d54-2e409c48d7d0@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:19 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm630-sony-nile: Add missing SD
 card detect GPIO
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-3-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: X-12wBOUt9qxSwX0oYIra5CBaFyTfD0f
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXyExk9R2RUMxv
 MS6vVlvMiuucX/gyYoBMMAGAyemmiLQr16vv/nMx6BbafXc3uP7Fw4KsvYndLfmHn4W4x+sgual
 gNBPYCYJH0wYr2gp22u2RSGJYrKx904=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16a410 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ZEkBDfZtAAAA:8 a=EUspDBNiAAAA:8 a=RaWDrJyAbOhMz-3v9DkA:9 a=QEXdDO2ut3YA:10
 a=zgiPjhLxNE0A:10 a=dawVfQjAaf238kedN5IG:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX8D564eGci+mB
 FEt7GfzkS3fP42d2AhOPuE6JRxx9xkHMVjlz/x6AvBMcR7wB3jT3STVL+mwc2YY0vCw9Lit23G/
 FQXpABPvrOfK6i3eb7eJ/F9YMtYASZ9x1OYvl3GCCOKRdXvcQPFhok6mnBiWHjOj+rxmI8ZkUNi
 xxcV4MgQrjxjd2gk+zEpWTBvT1/e3Pw48Gzh6fplVRvGtIxp9Dy9wTTzX0rl5YsApaDrmvQ0enj
 eqHf32FcsuYPWJa1KmmdJEVmedXM9LH4UikT+zOnU5zgL6cDn/irsOv1EPf73Np807CF6DLyTso
 IQIS+NlC0azx4Xk5HR9eCgy8d/RTugMYoxg2wtLeZ5L2U2pfjZZr8O4rTn9fwyVUUMEISUxDbrh
 IayF9aQUaJFjijnJ24hiWjvXZ2v22aUFPdgUNTZ+tm3uxtFB7o4+wT8GyzegASN5Qs6yWS7FKqV
 lkfiwK0bELo90qvIUAg==
X-Proofpoint-ORIG-GUID: X-12wBOUt9qxSwX0oYIra5CBaFyTfD0f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Similarly to other SDM630/660 based board designs, and also according
> to schematics, TLMM GPIO 54 is used as card detect GPIO. Missing
> cd-gpios does not cause problems for linux (driver falls back to
> polling), but is needed to fix SD card detection in e.g U-Boot.
> 
> Another note for Nile boards, due to combined slot with SIM card,
> this also can be used to detect SIM card presence (schematics call
> this GPIO line "SD_SIM_CARD_DET_N2").
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
