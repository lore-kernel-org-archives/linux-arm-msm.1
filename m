Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994476;
	b=ssbQS2pVVzHoSgoOkytuLHUpZKfff+9EkgmBTdLrp1nt0RVxFF55ZMbWnmaGM0dGFyWo
	 Da9O1eq6isBhVopzmsiq+KEZF1H8/r4FoRtqmcgWhINOffhErCS1y+4dAUMz5UBD9RqPV
	 7KuettEBZP7JgoAfdWQBwwlQKXon/PExs2lnu6euykHirTCp3j91547BQF/gI3Zrrtijd
	 cLk76TSKPmuFP9BiTCtxEC5F2rjwNGNlxmYYjvYExmChqnp/mmUy/dWCfwbt1S+j4Oo8R
	 9CstQY+FuqXdc7LJKvKLu7+Y2QCRhq+lSdEQGXEV8F2xwByJFlsbwsZ6rnxtyWMZ6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994476;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pddUBh9n2k0JUDvkHRm7cUBs1gQj0kh0viEsbHNWJUs=;
	b=Lc0aXgCsgxoXiDm8d/lN7ZiD5rBd4Ea58OTJIurliADLZCP7LX6HnkMCGBliappYzwTM
	 YCBkc+csJ/3JCVQTORRz/270XtQc20nzT5pbsBbP4Dy266L6zKJG3L2wwSQNlhcCxm9hR
	 Nsy8IE9ZTrRHPXRg3cox+EhyjFUTbMFAGUtkuBNw/B5L1he4GUMsheNXEnb6uN3LQgzWk
	 SZX108YHwdgrNODJyEuZgtlgW1A0ohQCsZWnhN4s+/kLq0XQfXKzwYGGK858+UZbTw2lO
	 aXTmEb9TddKOkK3Qm1dPnamxqESrNONAMYgNgTtupT3EXF6CSaQUFulGgCn1dPiJU1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jy4I/Y46";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RhPRnxAW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F150606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F150606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jy4I/Y46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RhPRnxAW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSr63405980
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pddUBh9n2k0JUDvkHRm7cUBs
	1gQj0kh0viEsbHNWJUs=; b=Jy4I/Y46l0cuII7whJi676nDSunmU5AJSQOcsWlX
	WGSEqYpU57F+3dvO3d+WEFmsW4Py0dsv2PzBpSYdTUlGT5am78+osWUsDBHNPcxi
	jAxtL6hsO81xdQBVTp32tlHf+6aECUVqIePkNLOecASyT3TzXRsrTDp2V00lV4e4
	TPsP+7nEajJ4Q5T9qHa8RoTRIqzC7ABX6MAowyz2tX+hS9/dhq9voa2BVzKodd/4
	qdQPoUM/088CEaYcEKrYoniuFAyAq2MWnCqAfv352fWi/NWzyCH55krT1wqFC08Y
	B3JYzz5sc650hNxlXgBz6Kk4cfkrpKy72fdk/Al7nKo7Xw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbakpw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:07:55 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9907539aff7so652641241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994475; x=1797599275; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pddUBh9n2k0JUDvkHRm7cUBs1gQj0kh0viEsbHNWJUs=;
        b=RhPRnxAW8woJmWC3wQ0fW+hwAqojL1t08hgKVVePbPB/HG+aTRsQbs7bLoX+JEYqYq
         aoJn/a92bFkN73524Ge6hzdR9A/iL1pmn1CjSS8eT5noo7M2vws1NudZppeH9ISR62XF
         Cvu//yZ3jhZ3yBQ6DqmWvl96C6sCOLwn9ojyEhF2tz/eIId958M78gNdkTcpsT/c3m+N
         UP2KMk5mOfVQkrUW4uSdSOLbZwbuyxcQu7tMxJhgatJ4VncVQeTIAhMeTorP/N17bWX5
         ya7y3MC2sybeefD3VWZOZ7SSZsIkEXEGMc3VuiAaLaT2CY2xMrHguaSa+sLF8yz0ZlME
         aHEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994475; x=1797599275;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pddUBh9n2k0JUDvkHRm7cUBs1gQj0kh0viEsbHNWJUs=;
        b=oiNrPWbTO+NQmwz3uW8jY/JIwhVwYhLqU1kOUidbO6Wdy0X1hDCkJB1JyoXepekWQx
         mIkj6lZ+JQ7fJy7JICGyd9FdjpXhgJ89g40TI8Sm2IAAdUtpNN/CqrHfb/9bVDJ2l/hD
         m4bnuTSvT/v+kUroahnuOJTqu0xjBOLnSPF4Li7O3TfhuZOaU2Dxda3cKPMF7vlE1SWK
         aiOUmUsnPcCZXrbvkveLgbOuHidfNCnuyDH6ZzqIn/v3G8f/ZWYeXsLEw1MV1QU3w3It
         rleOVeswZ4VILTlDBM8QpQ2XUq7HselD+NjX0NNlKvF7fHW5CAhdaGqBOYhISGMpQv/t
         2zQw==
X-Forwarded-Encrypted: i=1; AL+hErFc1W3/IuErf5/dZQyTRScxSOAnOjOyJjIhqlJl/lyWQrUvIvmszM+J3+WDnMP+clFgqiR3qG+tJQkwm1lJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFhaHzbMDnVahuL7bOh7dhyzQ+HOs2sbzey46sgXcQOAMNKJt50
	VQ2rmPelt65C1e2bZ+thXVxIQaQ1YGWzjLJ0pbupC8ttrRDuTE8fCL6i2ufguxzewGKoyDFi3oP
	f2q5RR3qgRQfxd0TNUqg4rSZgd+mChJ/cWadCRuQ1wJRFX5j0rjvzBOoc9GFyRvzbGsB4
X-Gm-Gg: AZFdTZcuWkn8QM4mYBEHA1cYJDZD835J/f4JvUcw3tad3LS76hfCjFW9hK/5DRutA83
	tyfmU8+NwjheKhmS2rFgDa/w/pF9xQ4BkcKb6uxI0DUIiMiY3S+oarNaH0Nn7i1x+jYu53dJSFX
	C/MJz8QxuUp3XwWljZb3t2n7OpoDzUz1LJg2VLVLb4ay5L9ZMcPSR3giZ+53i/zotFJV8gKengK
	GEmmSwDIax9cLxNMm7MgjsZ+rc/kjev+YJGTsal6SLo3pLu7k1CGubCWciY/Z0c5os5dsihdAGz
	/CFt3Kw4P4hIjNFt6IiLakBtO07RigOV92bZfqUzjrCozYsVvQKdUz1ve74wUADNrgu1MuMyY4W
	210Knjp8APGvv9O3H/VIoUO2p9DjPxmsAZSr23EYDQ8fk7cKCVq2V7qMrqOk7IlVEV8BKXXsODA
	==
X-Received: by 2002:a05:6102:3e8e:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db73416e1fmr2052405137.34.1796994474617;
        Fri, 11 Dec 2026 05:07:54 -0800 (PST)
X-Received: by 2002:a05:6102:3e8e:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db73416e1fmr2052370137.34.1796994473812;
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af751bsm5542958f8f.50.2026.12.11.05.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:07:53 -0800 (PST)
Date: Fri, 11 Dec 2026 15:07:51 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] Revert "arm64: dts: qcom: sdm845-lg-judyln: Add display
 panel"
Message-ID: <d6ogppfv4xgueajysvmdqqrd4t3i5elk2pa54tkphrj4cfaeye@7iti5n46p65f>
References: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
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
In-Reply-To: <20261209-missing-panel-bindings-v1-1-ee56225bb186@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: KVso0sLeHQddZHdxraNhOsdQm6Kt0f4w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX7A72iCP348Y5
 DBj7woLusKhFetmIAwe84eCClZ/k6AkkDKevQegDblWez34VoXLD/LIjIfJ48ynJlN1UxzVQID8
 Jb3n2SS41TSzHQsC05LNFkAxHsDPCmuXQ95Fi/rJPd6wblvGD9WXNcpNbh3k5Mr3oqgs3DT2Pqj
 /YLZc9JQyX42+IP226b+xG6yu0r3DDhSInRq3ZHv8WjfzECuORolF16cETbyPRk3MjNY1E6TP1y
 j5a6rxRSEW25C4b9BT3rLAn5Mm62gIbowiVghgSbK0lxG59xWkCBDso8U3K86dDqx/nd2oXWQfM
 vefKpa3VbTcf5I4yQwLHxPBF9/Vdvl9eGj/U1XBmoaybeIQH7uMzWnZ6YP0ho1up8E2BC0dLZoa
 S9UCRQ1jMNnFdKWMSMY4AY9Bj7CEflu9BRRFx2JFuOWSQyYf6g1UlSIBwVQWjWXCHDm4lVbPIX2
 Z5U9o4Wf6F9yWneS3PQ==
X-Proofpoint-GUID: KVso0sLeHQddZHdxraNhOsdQm6Kt0f4w
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bf5ab cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=WVM7Qc837_KuKOoYwLYA:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXzgUmXDvpzYgO
 WEDvgorJrb3+AHkVJl0pyWQsoulwNK/ZEsdSGY5X7rAcaePyt+Y1WbFN4y4KgP92CFTPoYqc8U5
 927BeohAFZB/3KWRw0eQrqx4XLqoZL0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052

On 26-12-09 12:38:26, Bjorn Andersson wrote:
> Commit 'c6c66aa3ef33 ("arm64: dts: qcom: sdm845-lg-judyln: Add display
> panel")' enabled the display subsystem and declared a panel for the LG
> G7 ThinQ. But DeviceTree binding and driver never made it in, so this
> commit has been a source of validation warnings, while not providing any
> display.
> 
> This reverts commit c6c66aa3ef33dc3076c6dac64003b29bd9515b58.
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
