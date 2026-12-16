Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424269;
	b=pXyqJkxpSIZ3jcsvXqwHu7BIslB7UVNs05VUVsr/OY5xtDfzlQZUfWx6J/UB55NCuVmh
	 aCz7CS46dBB0LU824ipwbYqK9KYZZjICEm3tQDsMk4jLGkppmO8l3Y8RKh10dPipj5GxW
	 oWdn3oiEv7Wq1IqZBJW2MiRG1YgP9OoVk52RpLMa3fmA8RbQjSYP+dl+dhKMVlN6hwMbv
	 3z8Lt5klUuhWySYg2I7M3Poc6XuzkmQR9WFwJPVn+kw5+15XVzq1XVD4olqXUvmPPDwx/
	 yA6tqH14MdwrlZJrl0bFhe+qSJMhQqaIh8aSsD53LFq9uymoYt2kd/4pWNfTBAr3IyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
	b=1OosDqXuyXqra+ITU9YYT/GAIfbtKSR+mw19/IjCsF2M63Q2r4AN5TuDcJddboxWKSRt
	 3Q8wN7kvGTXnRBSvbEa8Y5N+YfMgO3CTewa15jDKpSuFbne2Opg/suDuCkFEB2E6/kgJ3
	 ecBQJn+WUPXUhzWbIlO3148RkR8cI1p1rKPqMsLbUL+rkEnMAy+aexai4FCrCi2Z9oE9l
	 O0xtBCeESbUhkuwgiL0DNIC+KGNUw8c7SwRcRbSvx36QK0NLNaAK0EhmrknRvWclpskR1
	 NKA1WwklJtoRPiMZ223sc6DooozJZLTj7NWVVqj5g7tmNwn/0grWcuvOuU2nJMMGVXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gniozMeO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HimlT98D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AD3606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AD3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gniozMeO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HimlT98D
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbHQU089115
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:31:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=; b=gniozMeOWlRVZfcq
	LgPe3l9rT0fYTmQwl8HpYgwtSNVaOKaMCq39oTMzbtoFo+w2YCnovwOtzPw6lbFn
	oI7bA9EIDQPOE4DfHIkkOjUaVgroSHcbkh+TfOvgs8g5NQGc7iKk9A5ZfPw+iywl
	/+zVy7I8Vg3D0Oq/P7bpUKycjOl0VFQUoBDUVUVE2CyuoiqB9Wb9K6sfVmAU8CQW
	3rPT2UCin/mJYcuoiS0aVRqtP1Y3nD1wJnUkSMu2d5cF/+sBjMMVTV8RbaapppMu
	oBaTkItp0hZTPsFqAoDfGzJe8ti0mqlEY726RL5bPfA4FziFQfXICYcr2gRUluGr
	7+mL3g==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2mjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:31:07 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86449e7098eso359303a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424267; x=1798029067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
        b=HimlT98DpgHKCIHDURuesd7+xI6QCTrQrx1Di88tlUxqUdk39lS7w7Yb+vL6IoA3s3
         4SYJJeJMOaGFPTjazbu2OfupYTAYd89vQSMR7zNHAgKlNaF9Ld21QTAJ9jJbDPAXv3eu
         JNGNb7tF3kIUaYYqADJusWf/9A0IDlq5kyEO/7wZSyo52qnT2DHKkM1l8dnIDNbnurW+
         6z6bY2yGX8EJFe0DLrAwZWAg9TBiHv0AQURG3F2iwv1823M0T9DIKIiNd2u8iiDkkz2m
         7kcsMJAQ3M+3TL9edn1BbNY4KrgSKEqVvwtTunz617/zTD4gvpg3ZXAeCcNEO27nWLnd
         H99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424267; x=1798029067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bt9F+HheWaJFr9kYUZONPZ9ECTAnnAlZ0kBnzyD9hmE=;
        b=Off1OUZ7VFJZjvEZtiDm1volbzTXAR+k6VxMSERLmM/EkbnUXGvC+2bW87mqyEd8Ra
         CVoI/frwEmQlVFQvC0GpmoPjQhBZidbWhOGB/wqZ0TEkwUlmi/rutRy46LJ2lHz9N6t/
         xD5w/8O8/+PBH1ZPMjCjyAPfOUo2njGGU2yobs2eWMre7wFUQri2cLnLwgH8SPHjuUMj
         nwMiNuN8gsFxCh39oXm3AnNSS/+lX/snPr+Az34hYy9Uova4elYhrIqvAXpaa322Qfrt
         vLzp0M56d48D9BfhJ3eMT86mG2gxNV7WltmZFICVFL+sR+uDlJi1tM/NGsc6te1Uy2Rl
         75FA==
X-Gm-Message-State: AB4q+uHuvb6ErYlt+zU3rdVML0YpZhrmKdgz1qWGRlRAV3H9tVfUEoYr
	Z6TZad36cPn03OEcAaODLF83C39YQlioME0g8udqZLWRJ3Xo6OqCCIkmtBs2aUSVQD+Wyk5MJLo
	3wMVMqAvRIuyoG59e5Cio1a6SFVIz3zNn1eao3Y3SXpgkkZ0YavSVoLp2MgtWmRRMkQxT
X-Gm-Gg: AZFdTZeC5szOCxEzWT9Ftof+lV1Btg7K28AnAbF5Xd/Jp6R9gqSDpgbwne+9gAPsHsj
	Z0OoRaYFdyr2XFbJvdJDb6AnsMp7rwcckUfbfTk8Aywd3KG4bypK1kk7f4t4+dOL7Bi7TjO+9Gv
	WtzlEs/G3Pb5o+gIJ02vIO7+/PZv9S4na7kr3BhObIyXWc7hI/mkd52tRx69FNkijfp4rRTGioe
	m05tBKTCXIb4EJEguQ9Q9t02cZqhFt/SO0CzjyUNeXSnMk4m8cT7IifrGfKU5TJt+jV0p4IlQ30
	C4vdBU+Q2qrwlJO9N3y7jzmyRh9rODsAs17DuD40c9CG1XheJXlOAP+zM1itcH9MDY/FzNSA5d/
	Jn84ehh8PXHymXAAZ1KOKNL4Cy6kGCbMxCnJT14OYnorGHONm2XQL0mFSlv5LEjC2zm/qcilGVF
	UWRHcy0g==
X-Received: by 2002:a05:6808:4e07:b0:55b:f88d:baa5 with SMTP id 5614622812f47-581f1ec4159mr3151992b6e.6.1797424266838;
        Wed, 16 Dec 2026 04:31:06 -0800 (PST)
X-Received: by 2002:a05:6808:4e07:b0:55b:f88d:baa5 with SMTP id 5614622812f47-581f1ec4159mr3151965b6e.6.1797424266334;
        Wed, 16 Dec 2026 04:31:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c90202cf7bsm1038755a12.10.2026.12.16.04.31.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:04 -0800 (PST)
Message-ID: <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:31:02 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22848b cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gxl3bz0cAAAA:8 a=wPcAHnI1HSU9uKjIkqUA:9 a=QEXdDO2ut3YA:10
 a=eYe2g0i6gJ5uXG_o6N4q:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: SUkXesvxKg0ryd0KcK8OjepouEXOHc9C
X-Proofpoint-GUID: SUkXesvxKg0ryd0KcK8OjepouEXOHc9C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXxhsRXl3XmhM9
 KGDR3pkxdX9kjOhY8sidYZ1WrVUsAdtiHIlMTT5HRDrYlxn81G2/7hu/qgk1PbyeDTTf0YXnjzu
 7bsw+Xv84WztitLyLlnndlCq2dy1j2M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXyVy5VgF1BgI6
 AwgmKAOPsz1jq0jisPp4xnfRAFZkIecQDfVg2F+k+HZy0edj8dYLKHzeTUViS8mKjtsrRb+NafL
 zx9p6z/bCpfyvYmzxMkIXE7XFtxikhJ5XKDuYBJTFZRdv//WaDeAfS3eMdvXUm31Dkfa35fTTQr
 0OyyUwf39ngY3lv9CfhwKG1XCPZRdWVBwHOqgg04QLP/NMccaruZoMS8Q0Zqca39tHNbzjz9Cmu
 5wYVnJfYaMQhAe/mgVqvGCegkVv4jTamQjEFvXg2qBx9FSyayavJMWRUVNz3fBe/vTamH6EzXN4
 g3uA0BwZnXKT+SNSH1xt0d3LQTzo7Iq0y/bjPFANMr58y9bsftR63ezyfSLW86v4pu8APNHtm0X
 Rppvy1KHG4inT27KafRpli/u86lKEZaavpyiHknVBapjhxnrIXij8PTQOg1gl+dYqK2BvN5Q/rn
 ihsRHzeCEskjEchgQfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
> drives, in pcie6a and pcie3, stop responding within a second, with
> completion timeouts on both root ports [1].
> 
> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
> as vddpe-3v3-supply for both pcie6a and pcie3.
> 
> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
> populated; both links come up Gen4 x4.

More importantly, did you do a negative test? Do both fail if
you toggle the leftover pin?

Konrad
