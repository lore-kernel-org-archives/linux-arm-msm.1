Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387358;
	b=MHgSsWtPXcD3RJHJloasx/3WbW76GTtTUkH6e2TT4ZrWMFjj8eqvHp/9uY7cUVjhOXFZ
	 PeHuLYYLtjD/UtxdVxUNhz0wzhELXt12HNV+nOfGc7nHMhNz7plK5yTx/gdhD6Yg0/Dh9
	 XowPfDnJd4T+NNgP9eDNguS5S2QwYXTXgE6seH8jsNc3DslK/p5V0nw6mhdZVqCQ/ZykR
	 Mtig0f60F2gz9n2PiFXNi+48dXiiMN8WcF3Lok3O2QdZ4MubuZxlXp7EwnCrQLholxa3c
	 c3upvwLYjvhrC3GimBut8Ut2vjYAkEaQD7TiwnkGvykHjPZg/Al6hyvw5YO2DPZId7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
	b=SYFAUi7hr6wrHyPTaMshwvHHC6i1JkdU2UnsSuuzgcGRCg+HaCM+0UgxRmJx2t62v042
	 /QlAD7/mZQsXsGjkxnJIqfE+A3y3EFq2/ZaQ0V+98egu8LWZ4iaDYpOQm5J8o3ZrIydjd
	 2Q1qGA3ru9FwnXb9jdDxfQtPsRbq+wA882aRd7rlqfI/mD1i9+lQCJIQhkj6Ya6OwBNsr
	 qd0EMbKR219SkPZXbHmCRmFnH5WsjSn75o39l8oJkg9EIFWk1GX1GSAmLBx+6l9vA20dO
	 mzE32wlvQ7PZHwKsCxe+pq0afmFyibyDkWA0Ji5j9VQpn2J7MyBm68vyBHLsDHG7WGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkqsA7OU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpGj10SI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798B4606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkqsA7OU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpGj10SI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bBkf056175
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:15:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ke34CG32U3YkrK6BSd/w63ZZ
	MzdeCU4y3s2//svT5g8=; b=CkqsA7OUy6rl4DJyEmNWS+MZtphJtIQR98rORPIY
	NihHcnQlnQojcsqN1npsFxRRLq4YxB6DO5mVmslPQjHU66x0N2nUexkjZtRcDk2k
	9PXaH3/MreCTKvCvsvlPDm6hxSCFZYMEKmKu1bFqnX35JqZ0HR2PL1A7puz2cRne
	ZMVqCtVZCH2sS85b7mxjdZu4A+XzOy8ulEH3ZipW11MTnZX634uGjl/1MwrNp0X5
	TOHU5hVoZT50Q2UCNPS8LdxVcvWsC5+5Jq4OqeoNE/WpJuVRtRr0QzeJwbv24phR
	rRKSSHAvRF5i+Lz00i9eXG7ysfFrbdtTgTZMW29iPiiM+A==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp598sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:15:57 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso1918546eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797387357; x=1797992157; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
        b=hpGj10SIv7NqoSv1ac+Uk8V9rfC1QEsobDjOxS6lUBmaPUVrO/Rt19x5uQdboSFmcE
         WOzdti8KzBVc/FQBk+/JSvxWLj0Cq1KZOsTktQU8owPU0uQlvOP+8R6VGmAhwgtLRiaH
         Roe8KS25FAJIUQDrp0KIlNvEyHvikPEu0wQHM4b38yjLmXHyFVsyN2svSfaJ6yOgvran
         Qs36vgmlUQRR5vA9h76JzVLDrFhCsFW79YTxOTINueq084MJRB0pO/f+XZy2/vcrYcFK
         kEe4OXozemtaEbIPqv1GZjRS2wED/eAJOzschpF3WmCvkppntXUmhND0CyyA+dg+u5Wo
         pngw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387357; x=1797992157;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
        b=KIvFpr8qBQfpjajZxBBKZ6K4FMV74Gacx+wYHpLfO2wXppjT7T/CgZFNLbmT5qMByo
         NVX6fgJbSRiFGLUidKTElxlyBFB5OUXuxN+Amoytcghp6ZraRq4k9VJ3llB7HcZ9ALRo
         q0cJw0de4zSvXQPI15lpaEn6tRaNEVnJhkOW4azUP7AUUDy9FqW/K64rps8lK3QyXeg6
         RsAb5lp8Lrd2yR2ZjC4//xoEG2N7DYU/0rOfAPQOF/RRW+LG/F2bl9AgdiE0v4aTf2wy
         La+e8dKYkDmp+3MMj925uf3qZDs+Jv6WtkAmU8Qf28xbg7pNaZBnv78i5gRnpbCYiUR7
         Xs0A==
X-Forwarded-Encrypted: i=1; AL+hErE4yRXXmoUCBvZdycmw3ZA+IuG4q0PBYtGxcMjwR8u5eTRiGoRTJpib0kIvA5sThi/hSshr9whnHCrhVRBw@vger.kernel.org
X-Gm-Message-State: AB4q+uF2b2RWLJJmaBlIKJvOYfvHx9gl1QeTIO4FNu4/Mwc4QKc318gw
	0eX9zKTlOGHNcCUh6TrgizdEEpoGxlR7WGIy2tWdB/SuZwSzbHzdEa60zYihGtGVsYpbpPuU1Mp
	4Jazx98dL2n9WZ6EAy8OwtfubEjMzufRhlYo9tq1Tr6+9ANNU4bDeLZi1uw4dfUi2Qneb
X-Gm-Gg: AZFdTZcqGs7PmyfrOzYw0spfQW3t7R+0GQljiQn63glQeiescrd9TA67rAfxWX7NCXb
	Gn4W+S5gY9m6s0d7rV7IzhWdoG30VudX+s4a6V4oZ8XS9bv71fBen9SPb9e3AWHio18mxei4gVv
	tyJG5FF2e7jD9Ae8MmbPHpkjbvTsOX/cv3XTBd5OyV6Ta7LTiGXKopbTebXWHI6Hzsxq/9RZ9f+
	YkWR6oGQ5rvzGJz+o9OkfPt6/Def96kyTYVb4z0KwR99BOn5LUnkWUY0ExPy1D9Qm05xHdIc7Bs
	+zCUp79ye6Rnh979nS3fsOp//4xvdzI43OP9d4CiqNyDMDmfC5tN8dFjOq5H7bLwJOVY5dx2k+q
	rsoI/h4lS+ChnZuRCABYDHnbz3GtwXXkGHcCqlyIaV+Ck82H/urGZbASg9q5bzoodrMUDojj1PT
	lgjOyQ01ZfJT8PFRYOCV0DzY1ChXbXKvAr0Fd+iqLC
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38a542d93c5mr1946848eec.18.1797387356729;
        Tue, 15 Dec 2026 18:15:56 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id 5a478bee46e88-38a542d93c5mr1946804eec.18.1797387356150;
        Tue, 15 Dec 2026 18:15:56 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm9553729eec.8.2026.12.15.18.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:15:55 -0800 (PST)
Date: Wed, 16 Dec 2026 10:15:46 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Message-ID: <ayH0UjF0h9s9hcIE@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
 <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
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
In-Reply-To: <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX/P90l7WhYSnJ
 3CoHWQ/+zLEB1bTA3OyBNPSaG+HKOyMEbuh0+dNsGQ5bguljFS5fWDVDuDuq8ywfQHAU6oHd6BR
 yQZvajVuP6kdjY7oCq9sJBQ3r+INwKY=
X-Proofpoint-GUID: MSEjFhv7NHE-4Tvs1GB5ZtTgybytY2-d
X-Proofpoint-ORIG-GUID: MSEjFhv7NHE-4Tvs1GB5ZtTgybytY2-d
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21f45d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=TmGwjh5yp3_QmprumyYA:9
 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX5aXBL7juc7xv
 NzNDCaSfhBjYjtHGF3Z3BFRqecBLZbxsHRgfqE+GH7osfI53bUDZH8a23Dcy5YuZaco2/WXZRZe
 sPtPEUadatJQIwiGc+8pr9+gTE2NiRmVNLgTX1Vdb7QTCbIR+x2O566yAQ9Pn6rD4wU8+kakmLj
 +gHCY2LYrdBFF1dglcrZFTKYwjnumPGpku6ShQk8q9PuOYCYgQUhAlASR7VXTHlu5JZKMgQFCaj
 T2XDXOLP6jQVjahR72laQDgdvo1cUcOtvU3lYtq7MPU7Jt2u/boGkHtAQ3+K8OGaxrQLYGNc1nL
 YlMNax+7+i4QxbKGdKMgnaWu1FZAjhLVp4Jb+XvEMBjxS9a+zLYFGbSvBDJ6q1CYKpRaHqZC146
 kdm+lRUuOPKoLoVVjaXv+TcQ7pw3tZ6Fx0KagraFcMavss5Jizraplg2UCq/ZkDlHak1kFpZGZh
 yd4Uy0BbsrxWgGOpIQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160008

On Tue, Dec 15, 2026 at 01:05:55PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> > eDP probe()") the eDP AUX bus is populated at probe time with
> > devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> > depopulates it. This frees the panel while dp->next_bridge keeps
> > pointing at it, and the first connector probe after a rebind crashes:
> > 
> >   Unable to handle kernel paging request at virtual address
> >   0000000800000000
> >   Workqueue: events output_poll_execute
> >    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> > 
> > Drop the depopulate and leave it to the devm action registered at probe
> > time.
> > 
> > Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/msm/dp/dp_display.c | 2 --
> >  1 file changed, 2 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> > index 3493cffb989a..bcbcb1aa013f 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_display.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> > @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
> >  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
> >  	struct msm_drm_private *priv = msm_drm_get_priv(master);
> >  
> > -	of_dp_aux_depopulate_bus(dp->aux);
> 
> Sashiko has major concerns:
> 
> https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com

I confirm this is a issue, can reproduce when rmmod this module, will
add fix patch in next series.

Thanks,
Yuanjie

> Konrad
