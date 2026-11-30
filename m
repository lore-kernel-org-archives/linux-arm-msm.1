Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015724;
	b=MYvt/YPie94IChMvMpaqoDzcmQC0Js5mCJHPTyZjp+ZNryTSVWbRXv464JvzW+S1/ot3
	 g/0VZwyPCZCbi5F4CjFKR92E5IPBrZPM9HtewVSesfASoEaMi1++9di6GFWlb6CHPp9A7
	 sudIw7JTuvSP5u5G8ph2lQ47JjsP/pQwxlvlu1PWHlfEA2unoe4xSAuqYzmomIovOEjSx
	 N3Gs1wrNGpFYQtOllGATSnqTIn38uzTcMBK25WR6fxFq81fnyo+FGYzX+LxCMkKvhgl2N
	 O6edNSxMC9Hb2+PCl+qND5RfqeC7lb96DV4yvm1FQWzIF4Wn2Go7LzTIKXytrA87/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wgNWcnsTNS7yp04NsKrVwuipzzkN8zlmoXEbsOOet0w=;
	b=DPYHm0tGOv4RtTHEhnp72GUEXB/6IByP2dKVXhavRxNtOwZVPBmGCvgpUaUrpqw8YfK6
	 vmIfvRqlcDTLhCu8MRi0iHbzFZsvZRiGaO+ft+Cq9eoDzTJg+Ba/CtWtKDh573hGVCVXj
	 H5dDWv9Q2MdE/ij7a9G9uGQBJdUn3hfnZaoQOSYYkgpa+0FIOrvqMKw+uYvNPd4M5Z84A
	 JPwP78fVETCgSOz129zd+uFjz1rP+qh9Umm7f8sTCRrDer6uQ4bzxqXTeNGkaYtaq9yIg
	 LlocIHd1p/pn2xZMgNBkCe2Ohv6AMZarOqLI9x6y2hYfCrXpEFY6WtKnO2g1Yy11CIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhHGOS3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edgDHN12;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9617C606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9617C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhHGOS3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edgDHN12
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU2R6IX3633705
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=wgNWcnsTNS7yp04NsKrVwuip
	zzkN8zlmoXEbsOOet0w=; b=IhHGOS3An9xda4ZE2sDc6u+u9m7ibTzREQiyiFp7
	Br0fWVrmAzKevUMz7Sq6suyzIF2Hf0+zn8zgwa0lEEBsd5ZlwYhnBh98AeD7uACH
	AlPEd3+EjGatCGz0c/tI7jeE100Jr2n3fCy7GOtLP4ktD032bAu8cOHVsI9FC0On
	QxY8sTs9R/HGtK1epXLcjMPEkRqPrLWprKlKX1YV2zM7ETFVXVBOwQM0ImB5Vcok
	PVu3O6WIxVXVnSuCioeiW35UKhvllvFXteKUJoo3rBfL2qQDi2PULCN6nVtTenmr
	rfaN29vjAw83/O3YKfz74uLnviB41qzDYVhWZ3GczMOeNQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1rec2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:15:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so9802270eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 21:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015721; x=1796620521; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wgNWcnsTNS7yp04NsKrVwuipzzkN8zlmoXEbsOOet0w=;
        b=edgDHN12yCPrDGNt4maPgW4VyDche2HTtN+3bc/FAOel/uwFoNBTA8AmRAkCx5UoNi
         p+U0CFr6oPoqSjCGiMRjmo+Fl8Shhe4pG++4FtVwfbqfCS0rodVhyIS6QR7Idh28uZjp
         9iCEy/slmW9xZhjPez6Uun4rM9QMn/fCPzSHvdaVfPnNoG87RhqY/FwuH/NaDgfJEHrh
         b447oQryxR8FEFb4cq4opRQVrQ3QJdMp5M4lLca58XIHMEbEwRS13h0xyRsZm941pZEp
         4ssIe+rv37X/y1PHfWvqb02eJItbkQ5reum2FIsMiXis20TaQ5YuhoyatEaeYzoxeiJs
         23GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015721; x=1796620521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wgNWcnsTNS7yp04NsKrVwuipzzkN8zlmoXEbsOOet0w=;
        b=bsjizt01siCddczCKPp3ZWXvdk5+vO1cCqUa4DbJmATAP5uA3mm8o+Mx2bstxRKGBm
         Lunzj4XoUSf7t1ZKUFGAB32XS8sBew8klndOE+opZHqeUEkW6TCTp/K3hyZUUevXiklQ
         UumIItQJQS4h1hLz/n56fwLSN8qSGLDxiXVMR/PAgpT4wIn+Qt4SSpLh2SFMGP6XWI4P
         8s9TfFSddS4sD+96z1k/IYI0a+uUG0AXyn9rWlvamSBE7nwChHel9HRQc7qCgtx3wWlX
         s83eySTpRw3aOn2+gdgPOAZNl5q3PU6T4g76tsqSwvhKzgHJtr5k4WywzkzIJ2ofBMpj
         xfGQ==
X-Forwarded-Encrypted: i=1; AL+hErG1ld8HJWD9XZK3CFc6HbsZff5guhtl5eXrRdtCSRGKeD8qkChlMCnwwG1qH/14YdRrF1yJmo7I2TmxPhZl@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bs5IIgc3m+Vn/5YAWM9u4LM+zbbwnVl4XPLg/nnZ1R8i5kgmu
	+FWZGB8Jchs8rH77qr+gBQaNrfsDl8WLmA2eQtbW1iMPW6OrhCcMhRMpNVEpnI9TwzlL3Ir/oa4
	3P528YZJRKcK1N5MK9RC/zgU2mt8WpP4775yJlJcg9P65RCoWfGZz/DmrNdXbvCaU2dUd
X-Gm-Gg: AZFdTZdbpbtoDiKCZKhc+mfr3/RYh/102K3ndNKd+kZLk0ptnzR5H1pvchT3yhwGsPk
	QqSZzRDl+Qtx+qeH/XVychzxLNKGVKkL7v1nt2JElrDIeaX08m5eZJGG/NnQDkMT4KbPZ9Zekjr
	yrprByD8txhjONLK9+68d4FAAnNPTOn1Juy6BsytURvvROPoFkKhKOgaTtoWNdTeYxYgjF6lDyw
	GdIW0M6wKlaVbieBl8jfAg0AadSD7cFMwbmUa8ouTkyvu3V3g6BqhKRke94TdhbB7rV+OJWPgT4
	8NmUXfiHowD+fVHAhipvaLY37AthjucwqLxJPQrvx5v4T2bbJZocSLJcTvlXto1f5L8UuFuZK94
	nrH1gjAz7B962HEAuZ1ZXUq7AlvC1+Z3MwLq7BU9gAObk/WdiMmmJ2E+l+hJTR1tXXUPTTIr4jl
	CjB9z4XGeXhYydZn0=
X-Received: by 2002:a05:7301:6782:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-3852ea8d7d4mr44139365eec.23.1796015721269;
        Sun, 29 Nov 2026 21:15:21 -0800 (PST)
X-Received: by 2002:a05:7301:6782:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-3852ea8d7d4mr44139338eec.23.1796015720738;
        Sun, 29 Nov 2026 21:15:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm55740606eec.17.2026.11.29.21.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:15:20 -0800 (PST)
Date: Mon, 30 Nov 2026 13:15:14 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after
 a DSP restart
Message-ID: <aw0GYlwkgaoTuDZZ@QCOM-aGQu4IUr3Y>
References: <20261115032027.414953-1-shengchao.guo@oss.qualcomm.com>
 <20261115032027.414953-3-shengchao.guo@oss.qualcomm.com>
 <c0a37fa2-902b-44c6-90bd-bbcce34a160b@oss.qualcomm.com>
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
In-Reply-To: <c0a37fa2-902b-44c6-90bd-bbcce34a160b@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d066a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=wZiRYsU8z3Rz7fHH0Z0A:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 6zj9csJSHyzUO25N-5hpPdjJd97Za1fE
X-Proofpoint-GUID: 6zj9csJSHyzUO25N-5hpPdjJd97Za1fE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX/znMLXkTyi/C
 5gk/bH+2+zlMuE1u+Xtt3iTBfc6hUYUTBYQW90PwOdEVXHmy1QUazZeFlXssZlLXgxxypKQWZc5
 Oh+kcRQwige1mLQ5nzgvrmlSsPnDQf+ZbrYtfis4Kueju2cPexGImpWB3kx5QSfySg0AJsIekGl
 U0+cYAbgXy6EpmOBMCNfX7mAnSfTVzwLaGLwH+MVQ/nXDVWaljchGCiC8uX9LpI6vz2peEK/gsh
 /+c1spcqquDMmT1EDUnvc+Esov+jEBEifj6sPxZxZ0K7LurOHHEanivMbhTaoDlU9Q9eczof2A5
 TQ04NQdWKG0FJ32aktOvvMNbV7No/DjwOhUFWo4q2zH0eDj+ruBkQq54sQWdt4ma06WnqRrolZV
 DM79lxY1p1FB2DXZAS3da0usH+su96tGkijSwnvPpw5XOQR+Kmk6lGoZD+tDxRzklE0zcE8BNjJ
 uWoVQTZxc1FRD1pPKFw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX6ImFbNIYKybM
 0sNQz+WVDGijldyjvSO3LbLGAsTK/jQtw26qObX92sZGS9bZ8rnItxWTWUykGfCMWyAOZHgeEJM
 eqAD3sDT9z+n/xTLk16XUhefV2ls+30=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020

On Sun, Nov 15, 2026 at 09:56:16AM +0000, Srinivas Kandagatla wrote:
> On 11/15/26 3:20 AM, Shawn Guo wrote:
> > The DSP forgets all clock requests and votes when it stops. A consumer
> > that still holds a clock prepared across a DSP restart then holds a
> > clock that the DSP no longer provides, and its later unprepare releases
> > a request the DSP never saw.
> > 
> > Track which clocks are prepared, and add q6dsp_clock_dsp_down() and
> > q6dsp_clock_dsp_up() for the DSP service driver to call when the DSP
> > goes away and comes back. dsp_down() marks the prepared clocks as lost.
> > dsp_up() requests them again at their current rate, or votes for them
> > again. Unpreparing a lost clock skips the release, since the DSP holds
> > nothing for it.
> > 
> > Fold the prepare/unprepare ops of rate and vote clocks into one pair,
> > so both kinds share the request/release helpers used by the restore
> > path. A mutex serializes prepare/unprepare against dsp_down/up.
> > 
> > This patch does not change behaviour on its own: no driver calls the
> > new functions yet.
> 
> Looks like you are hitting the devlink issue that decides to create
> provider link between remoteproc to clk consumer instead of prm clk
> controller to clk consumer.

Right, I see the same on here: pcm1681 has an active device link to
4c00000.remoteproc and none to the q6prm clock controller. The
controller's node has no device when the remoteproc binds, so
fw_devlink_pickup_dangling_consumers() moves its consumers up to the
remoteproc.

But fixing the supplier alone doesn't help. I hacked in the link
fw_devlink should have made (clock controller -> pcm1681, fw_devlink
flags). On ADSP stop the driver core unbinds pcm1681 as expected, but
nothing probes it again after the ADSP comes back: fw_devlink has
already consumed the fwnode link, so no new link is made to the new
controller device, and nothing re-probes a consumer whose supplier was
deleted and added again. The card never comes back, which is worse
than today. Only with the link re-added and pcm1681 attached by hand
does the card return.

So a devlink fix would need to re-create links and re-probe consumers
on every DSP restart, and would still tear down every codec that uses
a DSP clock. Keeping the controller across the restart and restoring
the clocks the DSP forgot is the smaller change, so v2 keeps that
approach. I'll add the devlink analysis to the commit message of
patch 3.

Shawn
