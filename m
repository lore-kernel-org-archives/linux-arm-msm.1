Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083547;
	b=atMe/lHr1OU61c8Jrmi/j1sTfBGVozbQ/ZRprkftbILAxrGEwAPjmmWL/2wyFsZ4Gu1r
	 4SWEsOJipUsQJKcLtDvPP+weiaNQr1oVUdn3K46fuflWJKaxpGrim8yMWKRg2XhpcmgUM
	 K7g9bMBZupZ+PuMULQpXn1FWEdXpI2TDgIQF9YWoSG50cXJ2gXjXGFJsdpgS7a8d9BIil
	 sC0B1Q5rvHDb2jGo1rusexub30dI1Qv4AMPPoG3OXlaeuNobWZZWzhKS4hqo6ZlhdSTAA
	 XntY8o1TazWintg07xn/OJ6Jlj324q/IOqHnhw6B3p30ZgKvDoqYLxO4JwwVOspCT6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
	b=sGghLvOSXDFKmBAEeiP4+6a5hWoTqIRLCd38Aqtg0C/6CGAj88QsEVRrdcai8bzDBHnP
	 aCdvOL0kYuFqJ9VGUajCMzu9Gcv9A0kbpjvDIxH/RffQqe2pkeFqhpEMHuDlBE0XU0WoO
	 V9l08x88yDRy3mrkJXyPBFT+Gzh75aNY8ulTYwEE5zozY0G5/HwwWe0rn/XcIS8sx2Mew
	 vgJF0DvCoZK5aZqrfLxerAqIwvzjfc1zx5zrl0uRkdBtNwvEr4MR/RSoKcZjSBl9XZVr1
	 trHrfUlTjE0XpgktpwEGNlZHZOUNOP6FFhn4Br89HdedK0iEGRnXRras+S+4DmRdHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pX0cSE39;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqt5stM7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F038606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F038606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pX0cSE39;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqt5stM7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aGF43153278
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pCBYoV8XcBfYHqXmJzrtih+F
	8Y0rv++K/9Sk2V/tum4=; b=pX0cSE398qsYm8cwqHCUlKduRI0s/QPyW6TaPaHT
	OqHNFBO4+jncGm1tN+qOkifyPW6uJTTqmzgKJ8Ojx/KXKr/y44CbGA1s8kiAj2Tf
	tTmSXDwIOJvh9TlO3ugL69VnO7Iu6N9AXLwgM15hCNTadHsQpXbwfUPLpilm/VaI
	JgWUZmH3G3ZOijgPjx6nwu0MZ+wTBLnos9bH96NfeumrK6tgLvLWllbYBMiGWqyC
	8BIlgYEnWzNhXxL1OzuR3QurqHSZj5KSodkFojkn2usGAYZ8fmyhpyjKtK4kKNGc
	mqt+nj32soIHsGSXy219mznk/n89WRv1uPR0tVKJRkdxuw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcek38v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:39:05 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so244129685a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083545; x=1798688345; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
        b=Pqt5stM70pJ+OBXKkIbZEnNbS+YWBz68bom9BmPn36R9sMYMvFWNrKLHwXenKpgU1E
         EX+3uwCsXbC7+KtoHVkRPiCigU0URL9s95I77jPvPhky2IGiBjByCqNGshSl3e3j1OIU
         x2arejn6DqGWj9NLSeBTTJYHuMFGyI+q8+zgPx29mxYnCxPDmuDiBp8UZmyhqrVQsfWZ
         XuZQF/eAk6HDx3PbDS0noYRMitw1i69+jx28ROKE/Q+be6wtHhvt6pGhRYvq2lCjN7Ny
         gMk6gWFRShnkinGkZvLgpyFQYeElS8rPIwg2A6pqK4mqKCo1HzKTL/QWU+UXNLVXBEar
         Wf8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083545; x=1798688345;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCBYoV8XcBfYHqXmJzrtih+F8Y0rv++K/9Sk2V/tum4=;
        b=QUANDz8OjjWDRB2A6bDaE/wkto82DPw4q8t1GMoJtDGODQsSlYhlpX0Hcc4kHoNcFA
         va5xjLBJKNxkBNkvmcytp2TQIaUYZMZURhqtQP4Kk2ssoGgiWvlsULrMJZKAToVoa3jc
         1x0Cm66wKGNQEe1PNKmrft0x6jrRE/dcMuQH121Y+UBtOSEOJYhFiELyTpVCYnXOMuTx
         b8XG82QPxSqCbP9X7JMokwQzXhy9XrUfT7Q45VG2BzLZgHeqzmMY4g01+dT4mfo3zong
         3TiYIOG8cGGrtDiL4Xm7NuLEp0WSX55Zk6bfijmv/ww7CWGD6frYvJXPXsAbj5UyptCQ
         B5cA==
X-Forwarded-Encrypted: i=1; AL+hErHt265c6Br/CvgTLaFbIQgTQqeLHnxB3uG8c8zk+jpX0NudgCfMLkmgmnsaAPhPg1BpUxJTmwCKolLcFSzJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGRYp2Pp4kKawJKTcVkvXX5/KwM22bdeqnhVUv9k+y1FV8ICtMT
	RVXhuG7CNiGwUO91+mZ+TysgEymPlI3oqyPDefw95aRDN9HfzD3OlGy/ox6w56aSDgXV7sHy2T4
	XS76tXnjk11Qfe9XIDX6rSe8iRSpHjpN3fLgPVuK4mx0U2s9uJ+MvFJ0YKMPN7Cr5CXY1
X-Gm-Gg: AZFdTZdsjcEYbwcL4RcHFwFMpWFbvJ3qha7L5eWO+S2y2m628kVoMBgOQwCeKEp0BUT
	ctciLNye8TiTYI7RrctrPLOzFNsn0pNwqRqh91W0uke8fl9R5QDDxA8U/LC+uUasUIyJJ31lSAg
	eqYRn/OUdFTfcxDhfBEXR0TGCWCy3U/i5KyVq5nW1Y9LPevvWFLKHbQ++pMlP9GveLUw+JjHlMk
	C9noqg+Le+vdGkR7G6EqS2khXrgFqrc6cyFBBk8GDx+H2+l4GPrvxoeMHuPgijKS05DmiX7buR2
	V4Y6bz5/x2h1EMOlsgYJCmR+DCj+i5iiAs6PUkuHoQge2+nrJK6y/pGHxAY10fmT+dP/2ozBrWn
	XZTUSSLlPTe/N+Nqr5D9yS1+cZ5O2ZoI9YGWE2YC7DD9NvxEF2X2oDMFnjOH/hn1IgLnmoj7gUV
	RMVYM/FGADP1pOzR4v6Vm8u+AC9DIYiI0qkNGrOcN8PmvQLXLZ67o5BaDZ/bMD0choxsIvB8Ud
X-Received: by 2002:a05:620a:5405:20b0:94a:d25c:ac3b with SMTP id af79cd13be357-9562cab866dmr1072658885a.81.1798083544669;
        Wed, 23 Dec 2026 19:39:04 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:94a:d25c:ac3b with SMTP id af79cd13be357-9562cab866dmr1072657185a.81.1798083544107;
        Wed, 23 Dec 2026 19:39:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5869dfe4csm2470522e87.39.2026.12.23.19.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:39:02 -0800 (PST)
Date: Thu, 24 Dec 2026 05:39:01 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: James Clark <james.clark@linaro.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
Message-ID: <fgjlurcvspc5gksa43qrtebvsdfyttycp7bxo5wpf4zmmrnpyl@joqkfawfrf2x>
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
 <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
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
In-Reply-To: <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2c93d9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=c7Jtw1WQN75viMHN_gkA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: 7y148kTeOUYEhHWs-5dRN2Oe7W8q69hy
X-Proofpoint-GUID: 7y148kTeOUYEhHWs-5dRN2Oe7W8q69hy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxNCBTYWx0ZWRfX8MMLfMQtOPV3
 V1OFaUW5Pvrn691BhDbO2FxW4xH2mGGRsS/AL97YvpudozevSnUp3XYi4FYL6kw0JZyNsaP4zo4
 CJkxNtj98s+IHa13OLXHoQM7rLctWdw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxNCBTYWx0ZWRfXw8c1XWOHKkYO
 aXAIsJ8L/N/dXGZnjH/EifGDJd8XmYDLDUSCb0gDvS0upuJ9hnIIOFshKVedBMhVle/O4UQGMNZ
 ZToz4gZi8vusK++qvsh9KWony0h1GnKXxvYg0IHY9t9hYUST9m0KUnOEObbip6IiyWST14/QHn1
 spfk96VSbLeeOP9CA+VTKxeHii52p/XkWDLULxWzfHwuSzVfVqxlj40UkNqe/lMxMov/jBGm9VP
 cBBJUIUGuQNeGocyJ+91iE4jF7gkCEDlxwzzNkIzZA9LDFZDeTB4K/TIGVDD8OtnYS3ayr2+XWe
 nwQMmPTWkjU74oivDMNgwYYgZSbSncT/7C94TJ9vkN4Ai19jv7m8uiKbXfy/15xCQPwCs72yeJ/
 BoJ9LBFBaIlztKYdBAvhoWn/D2AoI4TQTmnANQNdueOqHF6sxNsHnmRrMjZsXqohRcNBiLqtykC
 jI8qeaR3YMtaqOhu9Fg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240014

On Thu, Dec 17, 2026 at 01:41:26PM +0000, James Clark wrote:
> 
> 
> On 17/12/2026 12:44, Dmitry Baryshkov wrote:
> > The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> > device trees, but defconfig doesn't build its driver, while it builds
> > the rest of CoreSight.
> > 
> > Enable it as a module, like the other CoreSight drivers.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm64/configs/defconfig | 1 +
> >   1 file changed, 1 insertion(+)
> > 
> > diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> > index b1d57aa26cff..ddd054bae0da 100644
> > --- a/arch/arm64/configs/defconfig
> > +++ b/arch/arm64/configs/defconfig
> > @@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
> >   CONFIG_CORESIGHT_CATU=m
> >   CONFIG_CORESIGHT_SINK_TPIU=m
> >   CONFIG_CORESIGHT_SINK_ETBV10=m
> > +CONFIG_CORESIGHT_SOURCE_ETM4X=m
> 
> Hi Dmitry,
> 
> This selects PID_IN_CONTEXTIDR which technically has a performance overhead
> and isn't desirable in defconfig.
> 
> Now that we have ordered decoding [1], when using ETE with virtual
> timestamps, PID_IN_CONTEXTIDR shouldn't be required anymore. We planned to
> make a change to add a new config that separates ETE from ETM4 +
> PID_IN_CONTEXTIDR and put the new ETE config in defconfig. Coincidentally I
> started working on that today, so if you don't mind waiting for it we can
> drop your change.

Sure. Thanks for the explanation, let's drop this patch.

-- 
With best wishes
Dmitry
