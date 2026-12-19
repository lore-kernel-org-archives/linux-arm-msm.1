Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679185;
	b=aJv5fEEF+BWUaGwEcH75zkhEJUhGgoFNZzej+7n6mpR1EsqwTxnqGeun5DVq1aUa4Zku
	 RtgePhck290R+xgTWLBNc3tV8bmN7jzAmMoU5z6dD5GuVsqX7TwpIADO0PXvDEUVtUQJn
	 +nu3jRTsQH6T6Fsz3jRjMA9f7BPwTNQVV28QiWRZ8esCnro/iV2bXHs92c6lASb2pOdMM
	 V0E+kb9eadOlyojcjuv48zpc1RKf3Q+h3dfdO+FackdEWlrCuub10GO27FZ3h3fdM/og7
	 A59aJpq0J+UOuqvIIxxkJrMdEKdE+KBVr0JUOo69rJIv6QgNkMhPpoOXuUKLuN98HPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679185;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EGfCW5WSUfTBsKjfGC6nzEeH9gyV+m38sqU8rvieIsQ=;
	b=Ys9x6THj8vwB2KQkR+ByGaySHQmwQPqiWgSZD7N5rlxBrXcpEbCeAbBcJVyhcFsdOdC3
	 cP9KkZyrPBf3G9CyAUf4LKCk71DcwVrPDXQ7Oel0VxB3tULf3kiOeNxbBV/ER4Sfnr6B4
	 nkWGPYPfdmcW7YCIS4x5WjQa1kxg9LKlcU8Ra4E2agb7B8E8N8H31uWiZo6AzjSagpJcv
	 47zQ6Nw6mWBQYhgmUgoq4yFu9jUaJjm5vwuQ/oHFDJGqsY5VBvKatYg+dlTsY6gB8zAyg
	 maXFc/5Ka4VS6m+qNY4P4VdKDOE6Y2Re5phCOabkMMiezoQcWluVsZwJiPyG7Td7GlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoQlVAEy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DylTBbSk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 123E9606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123E9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CoQlVAEy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DylTBbSk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6ts5r771814
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EGfCW5WSUfTBsKjfGC6nzEeH
	9gyV+m38sqU8rvieIsQ=; b=CoQlVAEykRV0dE2fDe5XxXbzFgOprQFZH/7i7fGy
	C7aNxhZ6amD8PBPMF/BxrOEvPpZoH3J1jabNzc0b/MOFv32ycPBBVvZDo503rk10
	pVzDt+nRqyBh75SHfgd4cRrh93oVm4+nYjOqYZll1q5Y25fS6ZTxa2upaTY8F0Cd
	QxLlGBSXvLw7dvMgAbOs4F6yML7gGAKAL+KOuzcEEHFS/qPcKjDMNKnQdiAqHybU
	r+BLTIwUaaEstTtr2NVbMvVCGjGNhDd3trOz8O1OFO2LRI1qqmG6Bqqd3VVNFbBq
	G6hl1395q0NPqerZsQrWi9e0i0XR5i3GSHC//MlqCnaXtA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes584-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:19:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so672210385a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679183; x=1798283983; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGfCW5WSUfTBsKjfGC6nzEeH9gyV+m38sqU8rvieIsQ=;
        b=DylTBbSkxYqdIS0/N6hGcPniHrJS++bautmtpoqtTa3y0Ca6vtgeL2FfTv/jhcMmzs
         UrgZLfI8LEvxx+oSv5xBHG0+i3kjCjK5g3TGv9VEJsiS5voozQ6e64opFcs+YgwmQhNi
         Rdrj3MvLNwWorYIwh6wRXuWSDUnEvQ/BOlutVZ4JkVStDYkRJyuInHH3aUDHMuNrE32B
         mPb8SfjDtPsJsHJB+uTZFVMo6AYrPfsVnw3jbf04Q/v8BzwOyf2vokUm/lPpzkiEBE1j
         +M5dLwpKbGL47nW4kiVHRfTJw34dixFj3PMku5aHilCOSpNWapVugIAtaQwjIC2e1VgW
         kj+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679183; x=1798283983;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGfCW5WSUfTBsKjfGC6nzEeH9gyV+m38sqU8rvieIsQ=;
        b=I8HQkb8Pi4jF4GciuKzoGB00jaxg6o/7WnepCpamJj0EMccOKY2vBLWsmjbiLP9m9E
         P5VJy14JyroLWe3ub09ybALHgzadLNj/4ARq34QZ53ZVMVqSWEUj/JxxL2ZQbk0XWuXD
         jLTDyxF2FFC4MEkwJJZKt1zo9dPV3opIWuISFnFi2zRXEKi6S0j/hGQrB4C2OD3ElETx
         NXAvzm+iqs5gSR2GhlBuzaSG37YitLiipnZrKQUbyLYOnK6o+3H9HMnBV5LsNYlhx7yv
         N5NBRYF6bd1u03vY90jPDb83xCmB2uajamUX0tQZozkoRcv8AOCj47+mkiJv/B+OgcBA
         Y/LQ==
X-Gm-Message-State: AB4q+uGo5nV8dt0Cb871RYLgXCq2M6+jiOsUb12slbO0Gyf0k7SfK5ZD
	Febv/00paj6YCn0u5NpKMO+TkCKka+t+5jlwwwrxKuys3mo0nQMqrETb5C7av7XJ8famP5zjBZg
	trjCY0zybwwI22DGdbxuh6lvU5GoVMDnBuAkut8ukmoYaARLZRVVT/ZifoO3x/fBdKr8b
X-Gm-Gg: AZFdTZd3HJ5DAawI7q1eBIpL6GwjfbQ1/B1CaH5kztPEPJX4LHaxI8N/HH7zrgmgulh
	Par0AOcoGfKOeTrhbiG1f+cNgfyeVks6wORCGRcf3zW0GLH1iYM+SzE/W4XZv4DbsDHm0J5n9b0
	T6OrJ/zavVqPiX/IQFVDzw6hGRqDoxYapMLUCMn/TMS6Us33j4vft+qNF0wIAdGLuTAfZVZfyON
	CAIR4ecY2Vsu/mGTPD8fYjK2wQpPCykdCvXzuFnK1GE13mOGJTUsuUbL2/736hoXksq1qxavnZv
	hCKH//dlSsXc+FON6mjsxthaU5Sow6uEDXFhJurIrlMHJb/1O5o3brbDmvLOCpkDdsIPksoiyvb
	4KHnhIT5al4Il5Y/x2uvn8NKd+OOnKohl3DBPohp7MvxmhXQpSf1seq1DzF5jUBbm1oesS7n+pE
	6URKAnNmRAKixzzj97s1vvhooXb71L/aF9jRsidvRiorZtJG847YaydhekA9n1e/kGQmpSu66s
X-Received: by 2002:a05:620a:f02:b0:952:7177:b893 with SMTP id af79cd13be357-9527177ba04mr58240085a.43.1797679183127;
        Sat, 19 Dec 2026 03:19:43 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:952:7177:b893 with SMTP id af79cd13be357-9527177ba04mr58236685a.43.1797679182676;
        Sat, 19 Dec 2026 03:19:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm308369e87.82.2026.12.19.03.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:41 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/3] drm/msm/a3xx: follow the msm-3.10 kgsl CP setup
Message-ID: <mu6koxdfbyaiht6tfvcpgyxswaonnplzn5sabhbwdu5h7qdvil@uu5n6lj6qs6t>
References: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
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
In-Reply-To: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
X-Proofpoint-GUID: kUQM1ta-ffKnV8RHkS33aBg-4LyAfxNU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6MD+13f161+p
 TFVXF0CuKmXJ+eW6m77jruF9Si++//j2rV/9byF7zueteiJcP9ManJ5tV/VAnMe05EiQ89pYTmO
 02Jio0yKvREVtQa5t4cRhUYc0rvIQULOqVJAVcnM1nkQ+9AYbI7iyhm9RsdSQ/Q06QFAe2nqzxi
 EnWyWwvs2khxrbaAlX0hFDhgyF9hz0kLOMAF87hqDs3uzP3F4V0GKSRaKjyaXzOrS+6ZmJ10iWt
 A06MjQXFp5l7S+Nv1PPJl2KDfMU+eZI7/CcqYme6R6aFratXAzOBCJK08Lr9Mv1CeV5ukSlekyO
 uds8mW2Q0r8/tbAeB0DcAlB3PFoUXiwU14hCI02pEZZyA/eJOPdeRHZPXKsxq2coP7S7BkS8bxB
 OJR27ipB1fhqjkyYVf7sYRNNSQ0fC9nuuG703U1sl0nB6VijeSCJYR3vTURHvWtL1TRIs15B/+V
 6c05TIYtGmB1mW4B5XQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266850 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=okYBnYPwUx2WZjd7xLEA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: kUQM1ta-ffKnV8RHkS33aBg-4LyAfxNU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX9EHdg2Qsjwqu
 Uyuml5D8X+kA49TZFxf7HF6f9nTVA+5myhMU6O3u13WnY8oloYzr1gBSGdcVDHaEKp5T6QOshzU
 3/H4IVF5YNLK0Wb+DmWMyzFt/ubOhfE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On Fri, Nov 27, 2026 at 10:15:24PM +0200, Dmitry Baryshkov wrote:
> The a3xx CP setup in msm still matches the msm-3.4 downstream driver,
> and a3xx_irq() silently acks the CP error interrupts it enables, so a
> CP error only shows up as a hangcheck timeout. Report those errors and
> bring the register range table and the CP_ME_INIT data in line with the
> msm-3.10 kgsl driver.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
> Changes in v2:
> - decode CP_PROTECT_STATUS via register-XML bitfields, not open-coded masks (Konrad, Rob)
> - Link to v1: https://patch.msgid.link/20261111-a3xx-fix-me-v1-0-d81f50f1ba1e@oss.qualcomm.com
> 

Gracious ping

-- 
With best wishes
Dmitry
