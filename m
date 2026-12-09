Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800159;
	b=y5waSFcbns93YnUeMxpBdguD0yHLAS/KIp/RdBCBvDgYLJjOY/LyFvBAOYFCMUTIp0fb
	 FO5oPGpqoMIf7SBa7lvjPVfw1kPV5Sn1Ns0jku7GRnLw7YMZIFBZh2VJAMS1EVDzM3DVt
	 o4wmxjAQe2ZH4iWaw9mmGJu1hRcI30r4D6v+p4CO7ktB6sg/+MiVTh1m4qin4WDyI1XA9
	 Dzzlgb3wY7RpWdyFjnuyDejmT3qp2MQQGv04IywrWJcVHNG6JYJIPZrjJ3SxsURH+RD2d
	 dYvdqJwKGdjbKvxhkDe1finpdexOkXkr/wM9IADeadu5ixh9PfU1PyvkV24n7w3lcaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
	b=U+WpysYMCTe6aQv6M5VqWzpoZ0WAsNuNwCxS31eQIPJWu/KqbD6k5lp3znD6As+uN4xS
	 QVRBuEl/FKAtqpFG9QxjiT2eaCTbOieswt9ilVTNeIW6TkgLPXTXSarRxLlCFDCe968B0
	 AXk9HkEt5iqMTRcRsp3ynV/g/zt+8UFSgBUGlbnPMuyUQNAuabFJFYuuyeDHkpPOlY4VA
	 xVWT06g4Rnbhwq/JDhaSH8M54nww/2MmOhb4iGBcgP3DxnIW2e23wexVIk7PWrqxucUwO
	 LWHIBSAuY9NDtreWgiryWmTYDvF1OW9K8d2WAtVRn13UQX3xtZ5fW0HZEgii9wfjlXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQbtBdIu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReM7CdgA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B6D606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 07:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CQbtBdIu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReM7CdgA
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94N2AD3868102
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 07:09:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yVAuQbQ2Nph/sVp+sAHgB2mA
	HZyRdo1dhullAW1xdtI=; b=CQbtBdIufCwYE9cBAD4nieUUFthAARPIHNto/1Ps
	LSRBKGIHRP24uu09StX/V5NSoE017bNVDHmjFTq6gEpKeKbhnQGj2N4hKcT0kPQJ
	IQa+4nLtR/IW0Nx2Q/LEv6FfTyXt91fC34bt0zcJc/J5eOhNCE/FZ/zO/cOa7xLV
	f/G2LRnsMUrc/L84XSlFYpRUQ8pdwWlpzLhyWdMS4monHb6oTOho+8z0GxBlmS3y
	McJ/AtwZ9QVWQE+TIl1kkGKyoXYyoFd8+uOqYPgb+4TZTpbQEvOEu6XWMDOb3NEI
	gbzNUmaR6jIubnl/V/2EUXE53cNgwZ0Ttq5JiENT6x6j2g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1abk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:09:18 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f021f3a9ebso510165ad.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 23:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796800157; x=1797404957; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
        b=ReM7CdgADL9pzKH3GR5WSN36280qSJfBR4s6Uozpp6VEf4smfA2vh+LWvjUhEqG4XH
         2pVSdsXcauEkrKY6OkRh6j4jW6d/FA0sLsMxGOv60M8VrOSegTAvwDGq8JBXDtSvatE7
         hIbm2qLS+6U3w/KHJ2xRK4nT51PXRCYs/wVJ/6x7poBr0MvrDRgLxZcVFgG5ep+NUwlH
         OTki3zjoXCuPAbP2x30DpSib75BgKZEFv4vd76zlt942M4pHbrYuhMI1zxGzBE6JAkHm
         NSByEttzwcvDKRFphnTICZfFEFVpINu05Fl1Rh+we4sMdZ3S4Muq0Bf5scWIY+fV2HKc
         cT9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800157; x=1797404957;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yVAuQbQ2Nph/sVp+sAHgB2mAHZyRdo1dhullAW1xdtI=;
        b=mi3dhDaRZyzbrNJg6sWPrmayj7hpcL7Do5QebuKeBwRVVAowmKPzYKHRneEpl9Xbwk
         Y0OOtXMlbCk+Ari/9ZsEi10Pa26nuVpcY4KsSTJP5DC9kX8i8W8AhZnULNZnAwFG4is0
         +kO1uHEnRevxqJkJG9EnqAtHkj2K2Wo/Fp7Yw1ZMWX1p6jn7ZqJMxf3S/oRDyQB60kC5
         r6kNPEiGTc1QsK4uqtsC18jEbld3n+Qn/AC41ikIj5KDCA3V34hPmWqihltCjqsdzJOl
         pFFESJN1w96zhztfWatAF2uZRXCk10kHnFLIlZ3yh5ttk7FSPZIJ9CrvTCt34gXVDdmM
         ed+A==
X-Forwarded-Encrypted: i=1; AL+hErGFz/uLyBSymQfx0Cl/BDmfyIuB2hMx46UDj8pUFejrvq0lLt2bCMgjH2AcEb5sxPLGA0XXPDXU/PZEj7uE@vger.kernel.org
X-Gm-Message-State: APuU4Z/ne7fNazp/6Zh6TSKXcuO2iWSNdA1HUSD2VagdZJ9T54tQQwSs
	uqr3R40uoOvk1b4/dj+hcfD2VAiuMhkm10B792iR8BsBjOHTL23emqJCOjJktKimwDqFEiuA4mz
	gW+nw6uahu7Fjdz3zCREaEHGKbprc3DUZ4pozrwjFWcMDRng5KeMhvkkhpHT9BQW2NX+FIOL0ga
	/z
X-Gm-Gg: AZFdTZdXaWOPIBKrHbGMBemWwYx+LR07gyvozZP3jk0LLgtANCqMDD3KGArjIl/1m9P
	LGb8dQ6GTlcpGpGTsrGT3DWce8uIV+Eh/OElo4WrFvZ8vkD1IRUu9p29OJRVkqaa0Sv48o7u/14
	HCHVafNOZ8+/eqrtIAZoz4+0PZgtcNkOfOCKPEurl2y00coZW6dYHlNN96AEIC6NJqjcjINXZC4
	almqWLn24VbJ3Z2f5RAw8LU/10giQCay049/FOoFQPj/7Mr9LluKM5jBjEhnyYdEX5dWrQb/pQe
	Aal49fxM7AhECWCft6oF9WsIfOAbj1uUGmPnH/qylOic1WvGdWWvMvw0IVtxWYpDd19aO/WcVru
	KYyF7O1jFm5uPzD4AjbGZlYl2Delf50rtKaM8bBf7oJdBQbHlP+SxiHHkEbjqISc6V/xe46Jn4x
	iLl7DOMPQEuiIeNTrkdbK5XaGLQtnEqJ44s/QTF9LTz6I7HH8JtKhcrIRUH7qB7kdl+Xer4WfTx
	mFb0mPqPyLq2zRsNgOjipqwmZmH
X-Received: by 2002:a17:903:19cc:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f42c706773mr30963325ad.2.1796800157152;
        Tue, 08 Dec 2026 23:09:17 -0800 (PST)
X-Received: by 2002:a17:903:19cc:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f42c706773mr30962895ad.2.1796800156692;
        Tue, 08 Dec 2026 23:09:16 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de7f2sm9740925ad.47.2026.12.08.23.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:09:15 -0800 (PST)
Date: Wed, 9 Dec 2026 12:39:09 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: eliza-evk: Enable DisplayPort
 over USB Type-C
Message-ID: <axj+lWaeRHA7An7o@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_evk_display-v2-0-e4223634aa2c@oss.qualcomm.com>
 <20261127-eliza_evk_display-v2-1-e4223634aa2c@oss.qualcomm.com>
 <e6821ce4-054d-488d-99cd-86853dffaba7@oss.qualcomm.com>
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
In-Reply-To: <e6821ce4-054d-488d-99cd-86853dffaba7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 8qNrf010eK7Uv4LoCxAQQVri6JyKsG8I
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18fe9e cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=_FFt_s6FSXaiRg6zZrwA:9 a=CjuIK1q_8ugA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX1mIiIqjvUoui
 CYyq9H9OvIj5Gy+t2IJ6DmOAQ61vdJTPVvSxE2O9Mbqoi8c56O7mZJG6izKEWytBeGYOkbGmYqX
 McAlDu540FtZCLBeS/wSz9y7UqoR6RI3JMBYrKvxb+O32RE4iFO349EEntjUzHSW+sl7Vjh32e1
 5i12j0UgRkcQLaFYKUAm/9aBb6QaZr91F6buTCMyMv4o9gjJ89avFMhlaVmeLBAFhSFCuvbmdA+
 Hn2QMGfsl4dkrIo5zTsDmPjHKSLHjJRXA4ZPnu1RGGNuUalqIXxx/Xqb6SGFBazKEwhA9O7SAeJ
 P55q9FaCWj7NzZHPqFMy9wQojA2H6WjCJ0asJ1STToMaYLvQ3zTlS2lsWDWW42aIjpJCZLjQIF7
 c8ZrAGOd4YcJbsP/7ja9HWQVUF4yGU9uD3fXMl3OhYohrYPaBekX2zHS2Z+YFyZOivnHoyBv8g0
 ioA+eN3CID01P1YaStQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfXzDf7NuwP0x+D
 2/YWo5kTVqxhh2x3rkV47quEfFZDDE1OqggdiPqYYxbdMIu5vNCxl2iNaubUUR3na9Mbe2eDIbU
 RizThEpZB30eYaiaLECmfQuZTVB8DMQ=
X-Proofpoint-GUID: 8qNrf010eK7Uv4LoCxAQQVri6JyKsG8I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090025

On Fri, Nov 27, 2026 at 09:31:11AM +0100, Konrad Dybcio wrote:
> On 11/27/26 6:23 AM, Vishnu Saini wrote:
> > The EVK routes DP0 to a USB Type-C connector driven by pmic_glink.
> > Enable MDSS and DP0, and describe the SBU path needed for DP alt mode.
> > 
> > An onsemi FSUSB43L10X on the EVK board routes the DP AUX pair to the
> > connector. Model it as a gpio-sbu-mux, with enable on TLMM 177, select
> > on TLMM 178, and L17B as its supply.
> 
> [...]
> 
> > +&mdss {
> > +	status = "okay";
> > +};
> > +
> > +&mdss_dp0 {
> > +	status = "okay";
> >  };
> > 
> 
> Please keep the label references sorted 
i will correct this in next revision.
> 
> Konrad
