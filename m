Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337208;
	b=WJsFIy8z/UnYETSCEgcuHqnh0muCe9HwtEM3a/DLUfGYr/oqQKGVMo1mCgqqplv6J8rd
	 +e3MbLkNUYTQQiOT0ClKVMrPWRWiMnEC5GYEwmwSrvat5oSg9vJTilFPlyb+tc4kvRq1L
	 4hnLyzde+Ir8fAtDUT/kxXOBaGGgVBkL2S7A1TyDA+ixGHQGc+FtDKk1tArk5ZYuzGbiM
	 SRj/prOLwNS9BrwS+8tMMR0XtU06g2WCMIaar6eK/L8OPB/or/alCFGa8MRJsLUfTt/p9
	 XYunwmPAuZyyJWOoQ0e8eoo/Vtwp22QOwvw24+RIGGg66JzxTb7bnDlgby+aVY0juVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337208;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
	b=Q5W9KMwXHh7DL8UFIIrx8uIQHM+o4tOUVodDUKFwo/fqm2RP75CGWNiDbV8ES0fG3dKL
	 SP4e5HJ898Cp6d+pWL2+l08JQMMp4CF9SPOBS0Y7hJ4+V3fuknGfWzVU9t49Jk2SN13xu
	 knEOJrQeskOKXFMgAHN7uXcUMYvZ1Wf4S78Ieq7K7n6AhmLEyzEC3WtnXDYU7sjyTNPGr
	 PFsgcf0E6/56oohtpPL4u33Ano/X/Tm2WPEjeOXqHVTAdr1Tyo5NpY/w0XpDnk0HIJYzZ
	 UQwg5MxhOpeW+jVmbOLXtTvONqLAyg/kZ9xKReqDuOavlttGH3jEG7vQq709QRWMz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="TXY/dtrH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNC5DACS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 195BE606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 195BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXY/dtrH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNC5DACS
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9NqKR2932534
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:20:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bICCRMHVkUfyle6Ck8JMF+WF
	Lyc9xkDqwfETelTOcqw=; b=TXY/dtrH9b2KU3vPTGTFUcu1btr8ffyKiP3cRnKo
	fTx6IUwJac4NTWDtvqGgSUXx/Pq7/U+7NN9goU4zQTvGcLRJuvGoM6OTmPSPLFg2
	E0b5hWRXiMejudfqR2+/Wke+YpH1TxFcuprLy7S9kwu6JMe3D/DtnMqaSfpVTpn8
	cTYKKjZI0tLYKva3jX1my7rdz5E5syl4CmE5Bum28zkQu17snxSXYYFTLEkl80Ev
	8Z2fkiHRgogOMhSQoLI5AJfgWa13uurs3nSWrULhJ69z+37mBqLNNKY3dqlJhcxq
	fmQFuFDMukpz87H7JnL/Cig/kMK/zrTB+W9xEbarC3t4hQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd528np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:20:06 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso943514eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337161; x=1797941961; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
        b=iNC5DACSAjeKIqY7wkqn1Yi6pdUaPVHn162MYmOMCqNmHy3IeHpFrGImIW483DTsvU
         fj53RNlmceobvXZZsA3fiWPnJ1x4cCcOFcHkKxBOqJtZx/nH+ZuLAoitaMezXKLGoSg0
         wc4L8a6gC8FNTEZc/oMJ2btEk+Pcy/b+mxlL7viUCt9DxHiEl+YFeihZ3M+UHVqcv9n3
         R1a1dWD8dkBPwH6rejGGLDpDal5LF786SSV+jqfskBi88SQOUvCpmnNrJeTsilqyjSKA
         hcmCGrRF8eaESqS47/XKf7iGIzGGwkANSsG6BBEuCPVDkS6Fj/mLuAP1UxhL8iC2p0FE
         C/RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337161; x=1797941961;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bICCRMHVkUfyle6Ck8JMF+WFLyc9xkDqwfETelTOcqw=;
        b=rVgrgWAxXPLgnaglbRomvq3iX/xjwxbquVHEsBryk141JnqJ4h+fNAtnSgSL7teoJR
         NOU9MwhYEHPwx/xHJGo7CX4D1UYmVSSYJMkTVBNuPHFemQlBLOgdz2SV9w0S/PeTTh9Y
         hFxA+qG/3Mizb1eotw2tB/tC5J9WgjNjl7HoNYFKdTnxrKYchhWAOBVgrz0EGTumN9oM
         9VMdzDC9/3GzVRkH0iVzsF7uuJAGKFVOaLiVEVyOnW+1dB42Y8K1g7U6Q3t2U6nU5NOa
         nETXVcNH74ZReB0n0QY9Wxx8TDDbdlf+ukpL86YLF4FKtSZDMEkRz1gmNWUqkq1YXFnb
         siDg==
X-Forwarded-Encrypted: i=1; AL+hErETgg9i4yDfkFLVTtArLfvTZCALUXfkX8mIYpFmNqQdjp2qh76ufNpLkZVfDWIYHZ0Ilb5QXsrNXqA8l3u3@vger.kernel.org
X-Gm-Message-State: AB4q+uGo41JRDfHVDjZLLe0Vk96vmpZOJlDpNGVY1/HxTJjmd7dlXN1U
	fwCAt0kowUz/i3GxHhDkebVG/cyvkra+cU+RKabRTOgx7sgEFtTP+80z1EiXGFiY86KcGEZXUmg
	C5mq+jzyBzIaCuAtaDUXTmGVEYPho6bzBemGW3u7ml1GnZY8AP7gquMHR+Xzw39OpvHeK
X-Gm-Gg: AZFdTZdKROFZVFmqXcCENqvmKQ0TomyMn03p+uSH6DHtvQcdGxJrwjB3qpduVfu+nXL
	hR8/IqLJmD9meCpv7yYCfibu7Y1zzOUTm1rQ4sLqm9stf/ntRbhNRXgq5yfZJv91IFQ277e78+c
	FKG0ueib4t1U1FwMHbkNkrGIiB/gIXF4zVM/utXLXIY8bn1fcosPSJJKrnaquCHvAPEdkKmB8M7
	nbSDHvRrGwCqgisblFif/L/1tOQ6tvi3xNUpRtvXxA1rp4Wi0T+hbjCpeqBypEKYRVlCkXzhj6m
	a4oPfzrIHIdC0qVr6gcRpKVwMpJBLV33GVJp8RuWVkd8St2O0JCMFSMDo3nvR/uMPr+HYynBnTl
	4TXgFW403/ppLjRK4Di1td8Xv7z/kotLLwnlrv8hbUa8QmlDuh2ksKEJ0tq/VNaz4erXj9K4NBt
	DreQQpHfiqinb9J1NoHT5uzDUxaQ==
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr2378173eec.6.1797337160673;
        Tue, 15 Dec 2026 04:19:20 -0800 (PST)
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr2378131eec.6.1797337160001;
        Tue, 15 Dec 2026 04:19:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm4811818eec.13.2026.12.15.04.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:19:19 -0800 (PST)
Date: Tue, 15 Dec 2026 20:19:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Sridhar Kovuri <skovuri@qti.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, brgl@kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: nord-rrd: Enable USB ports
Message-ID: <ayEwQDyMEHBOSlkZ@QCOM-aGQu4IUr3Y>
References: <20261013-nord-usb-dwc-dts-v3-0-bcaaf3faae24@oss.qualcomm.com>
 <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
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
In-Reply-To: <20261013-nord-usb-dwc-dts-v3-3-bcaaf3faae24@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b213076 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6X-XgZg_yL9J1kcPQ_wA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXw+Dfff7zfmyq
 mFhgH3ImAfvS8OINpikJOXCEGqPhuXpVSKfD9vxnPQRKbVt6uYhnXCpOP356c38v7w3UWgt018k
 eHwcO4UtvzrdZVWrSwyPkX/dx1sGQXpDnLenlCvlpG330wQT3ZV/sTjaPyTFb0mNxLWqEuIYbR+
 TPzrATjeugFdw++f2zRWULnWjYSBpdPaeyPi5/1Ywf8A/kvsi55uCK2YUwi5R9bvFFgfIUQePqT
 rRJ1UadJwQjJxxIGjdD/xAPUO5Rn3PWghUdcOhgyRkvdONn9LwI3XaTQZpffmwkCHBYeOjUe/CI
 OxvEVOiJX4XUBh3bxeH5qx/vK9PhoiGKqpbqmN015vfGZE4lP6lFSO7SG4/bLAtOHCe7/9BpwcO
 +B+YfWI0ppLER9AaTE4HjgKKPv8xTesIuj9wkiuVP4k8hPJvpDtcFhN6bE4TdAiBXctWA/HHA9T
 BS05pN6qEBHegb4nRkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXzDGsJCmbJXvl
 FMepgL0Ka/oPxHz6nG0XJFYjwFVunn+ubPzTZ2qnDAHNRiFxcStB7vcUA4wRc0jC/XVPDeDap97
 ld0CtrhBFtr9kw5XHZa0hCqpGAHgOdk=
X-Proofpoint-ORIG-GUID: aeSMqnMv3Ow6KT5UYpsyjG-dgxN2-clU
X-Proofpoint-GUID: aeSMqnMv3Ow6KT5UYpsyjG-dgxN2-clU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

+ Sridhar

On Tue, Oct 13, 2026 at 01:34:48PM +0200, Bartosz Golaszewski wrote:
> From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> 
> Describe the RRD USB topology. Enable i2c9 and add the two NXP PTN3222
> eUSB2 repeaters for USB_0 and USB_1, supplied from vreg_l3l_1p8 and a new
> fixed 3.3 V pre-regulator, and reset through pmau0102_i GPIOs 9 and 10.
> 
> Add the onsemi FUSB15201 Type-C controller at 0x50 with its interrupt and
> pinctrl state on pmau0102_i gpio8. Unlike RIDE, only port A of
> the controller is wired on this board, to USB_0, so a single
> usb-c-connector is described and port B is left out. USB_0 is configured
> for OTG with usb-role-switch and its HS and SS endpoints are linked to
> the dwc3 HS endpoint and the QMP combo PHY SS output.
> 
> USB_1 is a fixed host port feeding an on-board Genesys Logic GL3590 USB
> 3.1 hub. Add the HS and SS hub pair as children of USB_1, linked with
> peer-hub, with the HS half reset via TLMM GPIO 170 and the SS half
> additionally supplied by a fixed 1.2 V rail.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Hi Bartosz,

We found that only USB-C port 0 works on the new RRD board (v1.1), and
all other 3 ports behind GL3590 Hub are broken. Sridhar identified a fix
that is to drive GL3590 VBUS detect pin (GPIO 169) high explicitly.

	usb1-hub-vbus-det-hog {
		gpio-hog;
		gpios = <169 GPIO_ACTIVE_HIGH>;
		output-high;
		line-name = "usb1-hub-vbus-det";
	};

Could you fold the fix into v4?

Shawn
