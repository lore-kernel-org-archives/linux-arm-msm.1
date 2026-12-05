Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505398;
	b=QB56voaSxN1XDfI8MweuRUY4Va03fG/CoTtaFyLbHjFGBMkmg6yGol3wnU0whfboZI2+
	 chYqXGDOM9nwcnkrG5baHOSFVuYQzKa35XnYtsBxDiBaQXoG1YlG1+F7aFfcwhKqklt91
	 f4JpZ6kNFtZfMO6ePZ5eCZycDunzxKmcIaIeSdnjf+uwsQ5BrFN2bfSbeNTJIxI54dX92
	 vJOIncctpaRP3gJz13RMcgDaJgGqvpqCTz/w71758veX89/1a5BBhXImAVzw1iHm5xemK
	 PiIzo+9/qworFg4UkuuCgE+8g27aixzNrOE+Y9BohJyBqurbQeHgmcFU/4lp6TqD9KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505398;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
	b=jSuFIV2dq3jeEbtU7h881H6Ll1aJniqdjALqH5LBPQtu4ag1tkvR76CA12ExcczCIWyv
	 fdyhbYviNJAP6xDbfY6BpZ3EP9uNQ4trCAgc31zsJnzXOtM8zHBJWCu/z7NdFfPGEWUr3
	 1gts1Ck6HdC/1ZeLPqdhS2i2Ejih5KpCtGdjT//5KSu6nG/M+UPlIdxxKIap0pT1Ij8rQ
	 mNWT0Rmda+0VcPtOpkM8JAzMSPfnSNd1YxJ6dWoMnObkjLD85rY8zJh0L+T4nISyNfG8V
	 qM0sv3qRAGz3khkviQdVZM5HdtbyXtgyvus31ZH2HpCKw0pi7CyCRL4UN5I2i6FxvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye2OaFMS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSh9q2i3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B5D606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye2OaFMS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSh9q2i3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6EM1919320
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 21:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=NtVBK84TbaiGsWLf0KFrbuK0
	tYRkWBjiQTbwKW13/CI=; b=Ye2OaFMS/5qygd8lC8IVxOnGQL5w7KPPA33GDSG4
	p2hAIrmODn89A94NrkQ89R8Nb8wKPGWM4bmJl0LKtjrtt8aNBe49QxlUOKU8sr1p
	Yb8jd4u/wXisr1l5HS+l00SE5RnqOCFvxdpAxdcot+yuqI3XJJIl6i5LaMyCq3SR
	1kVOI/9cupRz1R95BC4HrNLHlyf6aUjKiVQUDslDdOF2kRbu2e0QsjjmIF0RqwdD
	aguw1W3Vh2KJVM/mLbAuh2gEP9ZUyo1sZ7SKMLxWxDPgLAIBWfLydjM3l7T+6Wo5
	qAzkcX9P9cv/MqowT53i3bzNRVRhGD/wd1MHaFd1IdhyBw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshj2w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:37 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so404942085a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 13:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796505396; x=1797110196; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
        b=FSh9q2i3yECQvbjrJBAsuFR2ruvWYi/TMNSLMZLGTldI1T3EkHYpwyaAQaPGFQRU1Z
         ptymcu8WNicYdOTmfFEpsNIH8GYZzn6NroKviUbOx/VdII+wpiukuSuKPeeDFf2J49TU
         eVTMNEzYg0k9Ot1pvQzTpj8w0QG6Q33hbduHyo5z3foaTCvsufO1XE42w09zz2UrjOy+
         MA0podH5nwaTI245a0TIP2C7YVgNQzG0n88rhiRD5EXI24p29LFPKTNmPJ05dlO6z+TS
         kNAVVu+FqGJWdRuq1/ejM0sZMgUV6bAx9d3ylPu5r6L6VD5AbWPYtffuvp5CPI67L0w0
         lsrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505396; x=1797110196;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtVBK84TbaiGsWLf0KFrbuK0tYRkWBjiQTbwKW13/CI=;
        b=jrnIJWaCOSJ7yeRiOXDxFC/PM7pGzAq3aCphySzlwHl+FDYOTHnrJepW2Gx0WK5L7v
         ZQPol4INmEM9WrtwD+119Tco3I5yd6WWUz/TOlxBkF5dIk4z6r3WX9+MF27VjSYpZFSj
         zpgFCuT/mE7OAdASZ9DgdkB6JtzH2sxsIGClPMNf146ZXrG9A1Pp2gICJp683ZE3Y7ZX
         tSCBX+/lNoKB7YbTa7q/g7RHnQlQCUsO5gdLXDt40WEzqeIDL447a9SUA5t3r6ooAQ+2
         kReyKu/Y7eKGwtJWCcAi8oJoJ7gftS70sUdArSWYwk8F9iWSBv+sgNAYP6qqRWFX7p0U
         ylsA==
X-Forwarded-Encrypted: i=1; AL+hErFRGLMBlhuGdGfT7+s3YHKZyE4ZQPTyNYeLgr9yeCAMe9BBjP0i1A5Uz+bUY2THBD3A0M4kh7Et7pR8JMZM@vger.kernel.org
X-Gm-Message-State: APuU4Z9+hFqooVBvXoV/xLZkvywSmaPjO2ZCArvvwCyQtDT9F0XjWefT
	VUxwRaPkolSAIf8zmY/J0EYTF0ib2vr4UOtU/KEt3hejcaGXkgEuHacRyrtUMzWGXGvMa9vQJHJ
	SyE+fr350mX83CjlbLwAlLZyTq0oDbbdh5+z2xpvPy+95By9ltZS/eSPBxPFRqkLITmdb
X-Gm-Gg: AZFdTZcDrJXf92E7o8OWWQuA4Zdxp+gEDtWxeuUQupysRy4XgLMXCJaTt/zYJBKvQh/
	tA8THqK7kk+YvKGmiWAGBMCmbwlWmM8loCBEnx2nGxYEPvK/7FmnhJgVAxHXRFxr0IZF7GQxsaQ
	tv4geHBNHk5mEyd1VKcDvOEiHDQGpH2A1pl9Ia9QWVZiSXJwDEETJD/vtAQv+9QRrQxhFQFRiKJ
	qA6K5KNjLb86IV3WIdbab0h90mR4Yi6kNPFbI4ybAQi/op93G8Vqbg4h2CTAnurWzBiu0jAgzOk
	2i9R/uxoEqlsGCX3QqgpyTeJIRPcUOC4xNMAlL5NbpQpx6aL1tpm+2B3y3iOI0r/20Rw4WF+iy+
	XSCBILDpmShViplJQ+G138wdIoH74j80A8H/IOqZ7BVJ6ioy8sG5unGzjPYmcgA==
X-Received: by 2002:a05:620a:29c2:b0:94a:7ada:a2fc with SMTP id af79cd13be357-94a827e169cmr956179885a.20.1796505396351;
        Sat, 05 Dec 2026 13:16:36 -0800 (PST)
X-Received: by 2002:a05:620a:29c2:b0:94a:7ada:a2fc with SMTP id af79cd13be357-94a827e169cmr956175985a.20.1796505395611;
        Sat, 05 Dec 2026 13:16:35 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf168b1fcsm56102805e9.0.2026.12.05.13.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:16:34 -0800 (PST)
Date: Sat, 5 Dec 2026 23:16:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Christopher Obbard <chris.obbard@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
Message-ID: <ujentvcp4e24ukswehwznancwdgdzjoevguvbqzokz4xedkdl5@p352bqjy2cz6>
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NCBTYWx0ZWRfX7yJvl/CwI6Hg
 jn1IdFLqnPUVAMyhDJQ5wjKAmC9TuWyY7lyyGpjTNUn3PZYKbbwiB6fdvn/uPluaz+wL3FuukIG
 DIlNVWFENP/fCYbJCr0gNuCjVKAL7oU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NCBTYWx0ZWRfX3Tm3jyBHqmB3
 v+tDjGLZGZfU082ZoLooQBVXtLFYOIbOutfKeyieu3U0UBNrTflIIH8LVhXTJx4PwAYMD8/tdwE
 veiP0lO2LWU7MOMRnviKg2hpjqGVfxfCApLPxT4mRGZO7nR6owoPaFIQ/keyYCgNe2Hh91rE9WX
 +Bn4SyLPHA3nPUYGBeeoMOdx/CkNCoDDoa15QaZaXyLYvzppaD7dEgQeQWaQHlyPgRH+Pw89WNh
 dFqxEflow1wfEFlVkTnxxXVtg8XkqGbHcnpIue+B0FELfVHkez/bLIGNtgAZXfw/wq325JpHI45
 uSMpuzno0+2j87e+vWW7vDjqGMuc+mvK+9Mz24RGFeRg20dwfadbR6ix/9rp6AI2rmWu9CunE0y
 jEfiJWKcUJbPhBZ74Y/LHqheIJzn0wCWx4mIbcgztqe+ZGfE9pUDPx9XVtJ8sy+dDTKh4mHD9im
 2LvofUIdXAIzFhiGuXw==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b147f35 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=aFnrYhuI4gMcc6hoiRcA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: w9Gak8BUZhQF2_3UxtHpM08yVCtOfaeN
X-Proofpoint-GUID: w9Gak8BUZhQF2_3UxtHpM08yVCtOfaeN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050084

On 26-12-05 18:51:41, Christopher Obbard wrote:
> The ThinkPad T14s Gen 7 sets /chosen/stdout-path to serial0. With no
> console= on the kernel command line the kernel uses the DT stdout-path
> as the preferred console so /dev/console becomes ttyMSM0 rather than the
> framebuffer console.
> 
> Userspace that keys off /dev/console then ends up on a UART the user
> cannot see. The Debian installer, for example, detects a serial console
> and starts the text frontend on ttyMSM0 instead of the graphical
> installer. The panel stays at the fbcon banner and the machine looks
> as if it has hung.
> 
> The laptop has no user-accessible UART so drop the stdout-path like
> the other Glymur laptops and the x1e ThinkPad T14s. The serial0 alias
> is kept so the debug UART can still be selected with
> console=ttyMSM0,115200n8.
> 
> The patch was tested on the device.
> 
> Fixes: 300f5c59beb2 ("arm64: dts: qcom: Add Lenovo ThinkPad T14s Gen 7")
> Signed-off-by: Christopher Obbard <chris.obbard@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
