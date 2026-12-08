Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720912;
	b=vLcyWXAJo3Ft8909jQB18Cw9c1YG68hKmqb7lez/cu/t4DRLKFGSwlxBg/JK08AH1OFA
	 Ytxp+RfD1iLwPPbwPqjWu886j4ofcW252ZPi1tfHhB04SwXcGVwQ7Jz0Ynsd4xV82fHsh
	 LB7RkRP7niHfMfNDRYe8+vbEKfOCtnDCf6Mle7fYI590WuxZhIKIADb9fCQrLSTtClOhH
	 FN+WBCF2erI/ueoznbRHz1YMfJAkZsJwiD4iroWwXTreJNWXjqLqfKrGZRiNp19DJCVkY
	 rhHhxvvuNlUF3Nt1aTVKaF/EVz7QtcwVY39YPGgeXcoY+WHGJLQ1EdwYxaBbdEv3eVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nZrcyvzZ5DpFH6f59nVxUC/POzLRqxpM0Emaythlb7U=;
	b=QcEnodiXd8OcORjNf1fTjGIH4TgXLewEpYU1oZQVc72mBLcq7LPc7o9xs4FjWCfvbrCD
	 8tsvtqi/2eT7hw++/XXwVPKAM2k+8xWCqs4Lc4vrQYaMpsxhHfvpm+kb64WCrSRqCU6sD
	 coq4QYXDSw34zFzdixJZxIoSsft92+5gB3J2A+/ItlYzRdfzcF/Lg4VbHmam9SLUAK8bC
	 77yTEx+z2lFZVrOhOPcbz0y/HFLvqp7v6AAXXnqJ3vgX02ilmbMpkmJBK6FCQUpjuhnM8
	 zTWF01b9ccH8meFdXMnKOKtJie/XpwtnG+/SX3iZsUYC98H7XNU6iu+DH6rA2JTef4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oa1nli8N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuytK2dk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC73F606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC73F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oa1nli8N;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuytK2dk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86OMsk1776120
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:08:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nZrcyvzZ5DpFH6f59nVxUC/P
	OzLRqxpM0Emaythlb7U=; b=Oa1nli8NmpmZs8056MZ4LSg404CVgSUfeKCUQREG
	1q1F+pi0yZDWhQ3jjLe9j9W/2PFMqayOKXeYV7n8DS3u1+GJ/UX53h8fw7kxphVM
	Khl4G9FI7KDl3aCRJLS4l44L0UR9HBoHpTWEiBHZtgM321OwWLWxYw0Vyz7mZUu8
	KVY1YON9IJZW4QxEGAZnRITb45z0dvIoZzgQ7NdOf/2G1jnMDJyAfCkt8YQ+0Btr
	v9f8wYGEMXma0yhLOC5P3XCX9XMGbAgjdIXUGTQN+1ZwrxBOJUpUOmN+gvRGpTB7
	8TzrkAoBgbycaucEUkF334+56CewXnYAw7wkOz7m9sEPmA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmad7c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:08:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so805764185a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720910; x=1797325710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZrcyvzZ5DpFH6f59nVxUC/POzLRqxpM0Emaythlb7U=;
        b=DuytK2dkKF899zT0khJUzdQyeWsxdHwm+x/2umTb4pJKxiAPuVj3yX34JtLrMC7d/U
         dgeGYvYbl4g2mW2OkyWGSoOyb3RlpklnOt15svNxpWsdX1YlcvVWtQnhncfaAIz4upQJ
         +dh8GPh9hqfxSNQZKZHVG0rTsmSx8FeNdSUYvOXfpb7zJe9ynutsv6ChY95n2Tlhc1DQ
         jLXyT1Q4/5getkNCGZSMdYWNLHg6CScSmFR0GgPpWRdajTuH6Ty0hjk/26ctJOBEJnUD
         T4XtSwnktg4ri/hwrFhDfFCymE3IJkM2ZgfnxRajUHQJulKcdZ5OyngS+d+NR6hDKRAn
         x05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720910; x=1797325710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZrcyvzZ5DpFH6f59nVxUC/POzLRqxpM0Emaythlb7U=;
        b=2J+of441PDvxMNmQ7fiRAxySA3a74dN672ezmoVr04EZ3TRuofl1OWiBWp/xKKKHqJ
         J6pLex3Qt22KtG9AF+nitrzYxKoNKXBQ9sQuFx+H5oFcnUWp36m5g8lJ6JfLX7632P7j
         tYwBiNVWzySvw8fSLl9MjO16UMZrk155mgdsSXdJ5Up+VxeQbFnnOg5ivABoZrzxG1Vf
         k99ppiWS56EX+BL+jOw2atmoe3KfNH1JV3kVSbKMTNF3+Fp1IEok0njBZXWNLhKnH5yX
         kYa13wdY1B0HNPVG2tF8LBtbZuIDOOvZydrqtXRT36FVeiDH1IKIJrcUfKDBN1IwLy2p
         RyzQ==
X-Forwarded-Encrypted: i=1; AL+hErEo9KlhzNaUt9ZtGJ2mUgPiQsuXcyvPMFSAF9EAuSqlwugenL3d/PSgt+41mhv+kS5y0dVfV+v/wwl+sLhK@vger.kernel.org
X-Gm-Message-State: APuU4Z+SFPotWr2o/yt3oaGoJHj7ARCYH1f+3eVjMlKj1LSd/wd8y7Bk
	L7TjSFs3mvm3UcLF970XnieeHWjHYeODhVCSZ8P/1mNldLujrSqneoY3xwasy18pbT48apOH8f5
	2Dt4poDoKbEWswMVL3vwK3TBnPoDI8IXDr2NF08Yxmu3yzBvfAW4FJjMolm+aNkSNtj6JDr4czx
	Pp
X-Gm-Gg: AZFdTZd6XrpXwOA5eNx9D/s64GrJ2yvTPrYPF8hoZgsffKWZgA4yoQAV2Y/Q1ZnQGug
	OLAT9GodLFQHSY2kTk0zLA3YGPU3d4cDM3N/M9pDZlsSS8OMjD1phjgDUlBdYIzd1FdwJBJS+/G
	UfaPSxW4apxfCNr1lVF2ivP7HHvvpk3Vd61CVIL/nv8+7AtCdyGzcf9SRY0KocKq27fDSO6d7So
	cVeqWFhq/SP+IzndQVyhjf8GIBDQWlDl/PFdWppFBb5M+mFFAzB4JFzIoNOOwOuuhmE2KT0AKK5
	odrazkY0VcNY41GQh/9YuVqm13vlmMyKSeEiOqeLdLKugoXltbffOGAcKK2lixQVhSZDykyGUCu
	4y4CR2cHEUvxXkrCWjgeQLZQXU8PiBiPiuiohs3tvDbAAgQABtbW0Qhbu4rcD8Q==
X-Received: by 2002:a05:620a:4384:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94a82dec604mr1758442885a.48.1796720909671;
        Tue, 08 Dec 2026 01:08:29 -0800 (PST)
X-Received: by 2002:a05:620a:4384:b0:94a:7665:6ea3 with SMTP id af79cd13be357-94a82dec604mr1758438985a.48.1796720908984;
        Tue, 08 Dec 2026 01:08:28 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c4d1bcsm57077795e9.11.2026.12.08.01.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:08:28 -0800 (PST)
Date: Tue, 8 Dec 2026 11:08:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: Write the sleep and wake sets again
 after hibernation
Message-ID: <ga2ebvhnw3jo5wmkjz5voz4faxtw3unfxe3nkoaf3pi3v4wkyf@52524xm5t3hs>
References: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
 <72c567ad-d321-42ca-8b7a-f6be442daefa@oss.qualcomm.com>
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
In-Reply-To: <72c567ad-d321-42ca-8b7a-f6be442daefa@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17c90e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=qaD7yu-DMg9Lnh0QsysA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX25/jgq+V/K0z
 HojC2Wnxt7pAdJJWcGFu+QLXOJ4FQwYSogkPcYrr+y/xcHV+9gCpszLx3NFsm2vfbPIxuX8nhyL
 FDMV56JamUWuWMjaZiphJD8jxxNVsnQ=
X-Proofpoint-GUID: 796SqS9hFSbP6ZavO95uyxTOrbbDX92L
X-Proofpoint-ORIG-GUID: 796SqS9hFSbP6ZavO95uyxTOrbbDX92L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2sAQOmond2SA
 LRsh5P3BeAHNWAhJkEL618mcEDDDsjTKp+IhduKBNh0a42M33SP0veL3LqA/y3t56/gHJyNIzAG
 DuGYi8J1OaUIUEZ3aZq0E8IGTLPsu5g0A0rWhDdk1O87mJRTrLnLPPi3/0VGbxzBaHXnqkDmDgy
 28+Tt0/fH3+Gw/ZZXeWp7TTI2Bc+c1H31ywYDABQH7NYaGhYacU80aY7kUD3WS+ArZCDoZtyweV
 qpnOTMazH8I9akrXaUs0janXU1Ohf+bxfRGloKIHQvcLR0kHtpyheNj/jcOTv3QfxAV4OFrWo1D
 5PE6ZuZalKKUgye4smvBrneNHnbSxHeU4d6dSOjsMVF6RkA7gmxt8NqCroFRzSZe9QTIEfSDI7C
 ozXGWIiYzrRW9XM6LrgDeIzFw4m1v8sCzsW/i/VH8oApgxoUaPmnLIxr33BaSRpo7FTKVcOjUHR
 u4nGlMByAoBSDZXJ2VA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 26-11-26 15:39:07, Konrad Dybcio wrote:
> On 11/20/26 4:08 PM, Abel Vesa wrote:
> > The sleep and wake TCSes are written by rpmh_flush() right before the
> > last CPU of the RSC power domain goes down, but only when the cached
> > votes changed since the last flush. A hibernation image is restored by
> > another kernel, which used the TCSes for its own votes. The cache of the
> > restored kernel still says the TCSes hold its votes, so it never writes
> > them again and every power collapse after the restore applies the sleep
> > and wake votes of the kernel that loaded the image, until one of the
> > cached votes happens to change.
> > 
> > Mark the cache dirty when restoring from hibernation, so that the next
> > power collapse writes the sleep and wake sets of the restored kernel.
> > 
> > Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > ---
> >  drivers/soc/qcom/rpmh-rsc.c | 23 +++++++++++++++++++++++
> >  1 file changed, 23 insertions(+)
> > 
> > diff --git a/drivers/soc/qcom/rpmh-rsc.c b/drivers/soc/qcom/rpmh-rsc.c
> > index 02b74c510c3f..3f89857d9d22 100644
> > --- a/drivers/soc/qcom/rpmh-rsc.c
> > +++ b/drivers/soc/qcom/rpmh-rsc.c
> > @@ -1169,12 +1169,35 @@ static const struct of_device_id rpmh_drv_match[] = {
> >  };
> >  MODULE_DEVICE_TABLE(of, rpmh_drv_match);
> >  
> > +/*
> > + * A hibernation image is restored by another kernel, which filled the sleep
> > + * and wake TCSes with its own votes. Our cache still says they hold ours, so
> > + * rpmh_flush() would never write them again and the next power collapse would
> > + * use what the other kernel left behind. Write them again before that.
> 
> Should we fully drop that cache as we go towards hibernation?
> (perhaps at a point when we're sure it isn't going to fail..)
> 
> IIUC we're going to have some votes that have been cast by drivers
> that need them and then some leftover ones

The cache is part of the image, so it holds exactly the votes of the
drivers in the restored kernel, which is what we want for the TCSes.
Only the TCS contents are stale.

What does remain are active votes the loader kernel cast for resources
the restored kernel never votes on. Nothing on our side knows about
those, so neither this nor dropping the cache would clear them.

I'll mention it in the commit message.
