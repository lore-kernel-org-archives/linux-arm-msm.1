Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121405;
	b=gAS1L0qTGIWiuRVSaxet4i/IkWfBwvvyJujWLyMpkqzQM+KYgCMWg4ZAK01ykW+fhP0L
	 z8e9JCaZOUg6wj/ik1NhtHi+eLlQ5JsZvyVilYqv5ivF1/NHghRXfvKRlGUdq4yevaO4l
	 G6pmjWsRPuNrJE+aqQyBwHHhAARh0JwYGRTkqJNmmIifA6W0+36bkzG7xfJ58qivds0eX
	 VdKI1AtjpLtIEBkIcYKxB+Yv5Kr/rII0xC/ccdkXKc/rEyX1xVqZmiVs3PmMsAWknwh8A
	 Sm313QzdjhrS/METubQZo2bOgQTZpno5rVuuVnL8wh9kyjh1wDJZMhZBJ5EHxPGfQrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X7HGCx9dGQnQgitR6cK21oclXVryatf39rPtj1wTjqs=;
	b=XxpjLhVPSIehrKTfeOo/T5o8GFbHpSqKHqdMxWFJRQsqWsL+D0V15kS8i4XpZynW40lu
	 7bh+B2g4YPNF1wCtRAAZAtjUTAeExW7QbNPH8cnL0DriB/iZIpN4iyFYBNSm7GAHRK4Lb
	 V/UQxLvpiUvuL4aylOhQRBvfmSwSgdMMumVNfACDjgEPUoscv0iupwu81zr33qDhd3J0M
	 vZBXzOufnBElSMSpli1LGczU5Gf9zS3YRlwTXfJIdtI81S4kZxn4blMRSh/XT9Hln2H5I
	 tcA71QHO6NJYjUC/n36L8peRwbKwUekKeWUHsd7C8vP+SW5Z8bbW2vvVPvvDj21CFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh7B0Xlu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xiva3MHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9157B606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9157B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh7B0Xlu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xiva3MHv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3V0Y2481195
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:10:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X7HGCx9dGQnQgitR6cK21ocl
	XVryatf39rPtj1wTjqs=; b=Kh7B0XluQGwDG5/pODfYnMwRG9hTnr7dpkp5UT1v
	ODs+JArzAp8/Uu5nHHMsKvUo+ACkpWRQoQgdHAwW2JXXU5HgoVPAmJPGHV1mxz2R
	vrS3mYl0zLb5WW9djkGQ54Q1/bQ6ilyTIbchEOjh6Kzh44OdtJpxi7Nnkcbx9+UU
	V4ra8P09wv1n9DFhdcOh7x5Dw2iOValPGWMZjVzzpagRn/NmkQnGlHXSaKkaEfx6
	2lWQ09opHvTRQsvrO+Kxj2F7UiiQOrENvLJrWu7xOBw1hlcNczG1YNT+7LDESPZz
	OW8FcNHIZRZyc0+zeMSqdGxRsk2D1MmuKx/YoHuFIyf8VQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpdaaqc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:10:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9541f7a9888so405410185a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121403; x=1798726203; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X7HGCx9dGQnQgitR6cK21oclXVryatf39rPtj1wTjqs=;
        b=Xiva3MHvxOOmwvOBNy3OUlpYjChDPBqvkH7mVD+ICUy2LgsW6cygxqspHonWWwFK0Z
         meInflXpHDkhMoo4LYHS3SSl3dt2yA7xN1KHf3PI3zhNEhVLLwLWVcE8+K1QHDe5hwTm
         ylLNqgQ9EEzlISPd0KFva300gYeISxZlc5KHPN8HNjuxKVDa44s+vkDluppnXPaaN9aj
         wChb4zUyXBKLx8NI8p/WAU238yyrx01S2Gy+864N6qE6ah1Ur4UpQ0rlZAZ+f3lajhX4
         fs2f8trsnJoiUzuWQTWLTIerGulXb+wa+7lgsDZr1UurByrRuDkjYxABQq+FN1pW1uxI
         fBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121403; x=1798726203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7HGCx9dGQnQgitR6cK21oclXVryatf39rPtj1wTjqs=;
        b=uU4J6Vze7Oq1/9coKRUEHu6/UjP+h3MuIo0ALLGBvcCEKQs2PI+ZKqvYsZR40frksF
         5q1jIMvGqGSiBOSAROyGDVxMW8MMoj/Lr+PHW8tpqamxciF4+H9iy0nxwuVHK2Xh6mMA
         a4KWJizQCb+7SB6YFxOW2jQmbGyU5hLHEaAraMgb63Tfnehf6gn1kGT1xc9djaaRrqns
         8cZipwNLQAjijGhDJxxkL0paJ18DbTk9bOvY36/zIv3dRYxK6Paz+Oyl73g2NoSqGPkW
         LzjCTTJ10HRBFa/t+uujpJGZDEfdmqeSSAWSsr+EXqfIxeID0ePhfa4ZjpbvuUluDOMK
         udWg==
X-Forwarded-Encrypted: i=1; AL+hErFgMLjReRoYFMN7mUHdi3IbVfT9yZzgMVbXS6uEepfIjWepLwdoffer7eWbK5gkuCgttaCWTLEvm8PNq5Wp@vger.kernel.org
X-Gm-Message-State: AB4q+uEwpNEkfiS3K1MOxNF8fgluFfvfMHYjBhNJt+A+gaTgFZqIsd1c
	s7iAlxG5Nkw2A0QrYLRBobfYkd1oddbWkXPENgRQvr+JCJAtW6MQ52oiFJD3iqx4iNjygjT71kC
	miToJS2jUKiQIyMFC4jGXeDRLwAsplDyiFAS9pxbjtrpG2AFh9rT70YuctrygrqX3nStk4LqEeN
	Hc
X-Gm-Gg: AZFdTZdY1RIwrsmjaNk8Fb3GGaG0r5FdhMxkM6JlwYtwYM+YiQBU875ua9gCuP+cQhp
	U/97SXWL1bqk3yqtkqTfb+dT6VrMEPWuYUCLVSv9ktiyuljgj+3I03hAeatOF3Mtv80Di7r3zcz
	twAY+2PI4ADE5q/Wr5cjmpLmSsGq0cN80xhLFH28ijW2QVQxbXb1Hnpu8ofLsWV76Ppj0Hj+aqn
	kW/aHj8gMSi3G33qI3caIeqfhdWzPRZvZIG0cLz9fjmEgIGeK7v6mRtQUSc/IXqewta10Rupkqv
	h+tPBxd67eXEOWZBCPp7jf5v6Go+k8lFgEBa21PFGt7dV5Cp/sR0UdNU69rxUqVNiccMY83DaIA
	VVQHzbehsjME5qunRJucldXY9Zlj+bYNZhsnSraF1myfdNC6S8ogGMkJTSz7B0WCgJPEXg/c3/D
	4=
X-Received: by 2002:a05:620a:410f:b0:955:312e:69d0 with SMTP id af79cd13be357-9562ec8df5fmr1616027585a.80.1798121402509;
        Thu, 24 Dec 2026 06:10:02 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:955:312e:69d0 with SMTP id af79cd13be357-9562ec8df5fmr1616018385a.80.1798121401801;
        Thu, 24 Dec 2026 06:10:01 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm17648507f8f.8.2026.12.24.06.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:10:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:09:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, abelvesa@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: eliza-cqs-som: Add firmware-name to
 QUPv3 nodes
Message-ID: <cfhwop33ur7igkejuvd7hhs6uwjk3v43yainhy2u2b5sfhtbkb@5z6gfcgbqcec>
References: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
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
In-Reply-To: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: gdBRfrnAhsX8I68LyEhAUxtrkKV9jtHv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXx++CxF+NNKKU
 /ipfU2EQyAtTqKbbac65tGnIQXUA+lDvvTdOnptroLXWvxgS2CCbZ6b4SQ0wiTmSFYWGBomX7IX
 yHFBxhDkq+NwQjL4YOcqE5yy4veNY5fKrS3CN8UHX77cQ/xWQ5ZU/ATD7XWtA/xcyxvJRNGyucn
 W66bIgMVZ139PIbyKSWeDILN8XfM3PlOdEXfJqS3Om9eee2XlEJzzW0+geX/arzSFgMhFRshMsm
 V9UkAY/1uwTb5gaHVkI3el0+nBogrtlfh3BcMjOVv3HkT+L2/MYbkwwCIpRq0/sVXnzbsbXsYfT
 UP1KqjAFeCjti17/sraz3J4hqTAswj4eCFOkBbnHx9IPm4C0XxCt2Q2LzBQbvNIT/ookP1CAVPH
 43czZCeNTFpZ4S2ICI8c7MH874rJzYVd2CMismN0oV2nN9z6CazhilWGXldk7oLOVP1tGXVZp/q
 t13Qj7ekW/ftDmtwmcQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d27bb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=B4HikTB3W-0rk1GVoTwA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX1q52MeH1/sJr
 U9reOxo16kDeq3lZkId/GlMIUsBq8fDjuO2SpCDb2SoxgZMMANiPt4H/WCOF6TsSYvxtDcnfGD9
 s+3UEbzQLXalffHU0gV8Tj5tm4X0of0=
X-Proofpoint-GUID: gdBRfrnAhsX8I68LyEhAUxtrkKV9jtHv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240056

On 26-12-18 17:25:22, Xueyao An wrote:
> Traditionally, firmware loading for Serial Engines (SE) in the QUP hardware
> of Qualcomm SoCs has been managed by TrustZone (TZ). While this approach
> ensures secure SE assignment and access control, it limits flexibility for
> developers who need to enable various protocols on different SEs.
> 
> Add the firmware-name property to QUPv3 nodes in the device tree to enable
> firmware loading from the Linux environment. Handle SE assignments and
> access control permissions directly within Linux, removing the dependency
> on TrustZone.
> 
> Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
