Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563035;
	b=FZvgvy3/BbsZv6YVZrO3UPh1lD7jAD3LoRiKuDTM+xd3wE72b1NZ9z6RYbUB3tnkv2s8
	 muuPgt6CQ08+I3UNslIzD64hy4u6eUqfQGd1O0deaImE8km7FL62lXgqvcrkxEPYn4JG0
	 r4Sd5TrcKexmIFiWTGXC0DkOn0KNM2KzSZrKRLinNCPIlJVMttstWoa9zOPlyKj5nmS/8
	 f0Yf5rdcz4YOypC8CjPBwBhfn2Xb6c314qjHrXMlnzdpqL//gOdF/qcyx5oDR/BwExT+6
	 9jLP1uFNs6PztRp9PPNS4Nm2jkCxGHi05VixUZbvawNukt5vqtPoTcieQ1m6KPXbuYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
	b=4q2X4+RMb9RTf7CCYCtdAJjUod2SdrFXI4WARJB0Y+cC4/FDlKdhkxd2OHbTeYC0DkpS
	 EVVGKSRnC1K/9xXQXamcfYegDElb1B0xHUVOLUklyCcT4dKcFa36GNvwEmCuuvv1Mq9Tt
	 xjh7RyER3wTV+5hovu8a2SMLJy6Dx/mooU3xoNcuutpPnBtDl2/wywj0tLPXAgW4uKC/+
	 jMGt6xM4xGC7scne8cwwBKaYR4s8OHXWA5CIvBEml0yjvkuhn8j92mA7UJHa8KBhLiXBT
	 b8NIwjO7dVzNy3PU48wtMZAcFjBHTFzDXM1eCc6U/wQRtKQaxEKKp+hfhYoP4/EJHvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hV3GKLOv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C50606A33B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C50606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hV3GKLOv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu2Kb4084266
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nY83SnPD2qv2q1XO5McOE940
	6lYOsh2yIzBOk4lDjyM=; b=EpJlNciAfs7/5SzdJO0GCJnwxM2+vVWzQF7NH6bE
	qMpBn3W840Y3lPp7/vLsyF1fhwWN0d5waq+crw46ui8RFM5+mc3X2/Eum7NRJV8w
	QI4cqavJ10T1XpWfmMtm+iYxe3YXPzv/c+2mJFvtr/c1fSwhcJ8BMNLl1y98ip1W
	Yzmg9+tnyULnCDhaAZO0mWpV7+homD3o7oGuvy+0ClTFo3ptCSevQLmdnR6K7dZW
	UScof6tgy86jlxjSquSpp5avN4NESbysQmGj9MoxZrIO/S7zjY0BQUXi+lTXfAfa
	K2ccMsUG0XBuq3rWnjnMSaSH1S+IR2ZPy3fGlYslp+6t7A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsgex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:03:54 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so288275185a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563033; x=1798167833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=hV3GKLOvwxszKfaJ8iKJ3yhZ/rNDKWwwm/BHQnvp3tgTXbK4IFuTB2WArx7rvCJ49r
         BOlju3Kf/1SUO/2agl7RALP5+t8BgikXCL5inesXGy+EdhX21ap43JwjkNGs/UBLbGRe
         yPhHFqsBxIRW0GHvUut4/uuK1A2/yDW7OTB5SmBdk0xrKBGAs1YX7jbBJI86N+kd66Gb
         GER04ypNB54zLoDsWsW7jZ9lqgIM0r5fwEB04/wQmT8Ls6uPNC6XVw26jFFNicowCLJZ
         N8nVPq2Ot8r0h+0cBvgtCMmMc6/VfwC72xI8rVx6cIMtSkSYfBLfhu1jS9ZEnIrcYs75
         dixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563033; x=1798167833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=fsa4VK269WjBtuNVsdBQO45MkuUnV+eY7zAN3gkXOoLT/d1ArnJN1xwuOJXJ3ngITz
         yLQOEA7nAL9A9HzmXkMst3JQxrcAxiqFSQY+cW/iHQRXB1zWUZ4ta+ZuG+Qn3osJMsKO
         9ZTUZfifisgohaZFSx2kuTHVgoOM1ROv1YRmoR2T+lNsxq3Xx5J7hHxN3lHi1EYmXeVP
         KyHcB1RUuO5/kGYi39JIdDWgDHxMLRPR5nhdYYhfVwJh6prVAQh+WJwCmNYYHWAphmPe
         OytHPKtgF/zmW98VPGQ7DjHt4KZjhSmiZA9OyUFGVPXo7VFb8L7E3k3pGb7+4N2soASD
         JtbA==
X-Forwarded-Encrypted: i=1; AL+hErFNZZyYPAwxr1+VHT2QutyrBDScIaOOFQoOfNfdYCJWRAz5VTUjxT/PQ+WHB+Z1BnHlnxIr+11PKWu2suHp@vger.kernel.org
X-Gm-Message-State: AB4q+uGR/MDwKKZSiXkzWr3Xak/K0svzzyuWIQKL6RaFHQSXpLE9ycew
	vmojpOFS7xj8+ua34odzHOJgJgo7ZQgyGTXkCHr1adskBo1UQg0n8tpHJVsmQIlIym7hbM47x7g
	aUTjOd+SegjH+GA2Y/ncbmKHC5x6/EQJ2+qqOQoS6Kxpru05Y9UoayvTZQSL7Pw9OUcsWrEHHyV
	GE
X-Gm-Gg: AZFdTZfJIYMPEr2KQAYT5trR2ghBNLqPOBMfqyrC81d9/eR26NiIccwUJFAnsxk4qkn
	kQVjWFmNVEkrJGCokkVhWspNYPRDFeWcZfuyX3aoeR1KNAeON8hvn1JwYvHG0IkPcvToFx9Onre
	3dUb7FL55OaO55Xo8c1Zv6iWLvGrYGmuxwFx/ZRkNdbsxd6tM+Qmk7yaDL0C9z4wzvfSN351rjI
	A9x/8ydjzBtPfoZWElOgvSRnHxprRZ3wHPIyLefCxZNqE1bDGP+NVjQuUuqRZyRlKWCHu60vKO+
	A0cLyAC+wM/UFgLfckZozbXmgYQ9VCTTg7agIOD/diBFWrPbdi8Crf6tCcd0TUf5SQ2ryaJIXBA
	Q7proCE/jr7ZP8OyoM//zPp0SfaCESSzMEf2ZY8NiyhJdYX5959MY544Yn+DElh74r7BfPDas56
	MWiNIIlw7/VfJaAudjMtAwZJxOzYXhOY/Wg8gWlhYUP15RfB7Ew3tB8nYFNVozn2gW2qY+q+Cu
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201771685a.59.1797563033618;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201765885a.59.1797563033133;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa579sm16232581fa.4.2026.12.17.19.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:03:50 -0800 (PST)
Date: Fri, 18 Dec 2026 05:03:47 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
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
In-Reply-To: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24a29a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=_Ve3lMYfJlmxjfdNtfMA:9
 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: udbRmJCmeonGaxGTRbmykUEdF9robY3h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX/8StF0WsepvH
 JUXd0OSiRjqa/R7Zxi+Wya3EqsEsI5Tb2adKuAM+8ry04VyRx87pRJXUKa0f0ThnRdee2maTJbM
 uey0b2CnKUjKRMXhs8nHoRhdFSdgYfyZsJ1JhHL4Sv4A/xVfqrudMUGz09CiVoUbv6fAc39T9vk
 DyZwsWh4OQYwVScyX1rZKAGPxO30LOSRLdilaBv/2ntxRBhgqaimdVvAWvcL2DT5emKMbIO/TMf
 ksbyP3Q/9QbiO+eEGjwApxV2JTjAhscNrO7P/XMZK8sBlxc4Q0kMHXEDVcB/iC00hUg1BVwj9B4
 rSI6dFxHLTByBbRR//1Zl3vlia3vBDSrYUhAzyFDOsAoY+uVYnZDEBi2DW2iB9cIvQdOd8hSwTe
 RlTOImhcHlQpk4xdi0JiovDTARReAu4X73gA0mkOUj6a82kjdvqcvSCJqVoM1OPoPdfa0Y5i3zW
 xmjHTfYORqGQTdhxZaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX/1ErQzctom43
 HL68Ik41fWiKEoDOuLCYkcv+PYxtQDxVUHNbxgUnv80W7DyIOuZpiGUgEEJmwvfuQaLzmC79xmY
 UKhvMHXNBZwcJ0sfELP7o+iFy5erE7A=
X-Proofpoint-GUID: udbRmJCmeonGaxGTRbmykUEdF9robY3h
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > The short-circuit handler is meant to restart the module up to ten
> > times within a second and keep the outputs off after that. However the
> > window start is moved to the time of every fault, so the handler only
> > looks at the gap since the previous fault: occasional faults coming
> > less than a second apart, e.g. one every 0.8s, never reset the counter
> > and eventually turn the outputs off for good. On top of that the limit
> > is checked with a '>' before the counter is incremented, allowing
> > eleven restarts.
> > 
> > Start the window at the first fault only and stop at ten restarts.
> 
> This looks like a random fix that's mixed in with this series for some
> reason, is there a dependency I'm missing?

Sorry for the confusion. The LCDB is used by this panel and it was a
part of the series. You merged the version from v2, but later I checked
the Sashiko comment and implemented the fix. I have been testing it with
this panel, so for me it was easier to post it as a part of the series.
If you prefer, I can send it separately.

-- 
With best wishes
Dmitry
