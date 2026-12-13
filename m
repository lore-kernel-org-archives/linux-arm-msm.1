Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797120371;
	b=bNDbf8Lvy7jFCv5pYtoH50J49I8dX/JA2KjOrEGvhOwj3NL+bvtWnCCLGodoH2evpile
	 /hEkyTIGSrf6scO+JWQDSDFpPt7/UpJJrAP0WEyScC4LY+Ols5mwMZ4RreD8n/1WyLNfA
	 FgF9/JHfCmj7PjBHX+3QZR6E3MiNkLEIETR3QRNIrrxaoCUq44qp5QzmjWr+3sYjDukJM
	 hKv+/d/b1JP1mVCMgne6IzBzQezNWr7iz7/XGrYNmLJOWNZY6yMDr1t3nR4rC4PhEcMGR
	 kLoglmU7F9MMcpZavFOansSjVsSWj7Krzc+12gA6ZsKUdxl91a8zGjq7YQI4RMd5Ayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797120371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bEYWzM1JIZm2uiLb2vWUgQa4j0f/EDsKADGOICKIEu4=;
	b=QKDGrDYIgH+W3S7N7F8gnqx0C8hkFymwvjl1XlfMAWwQASQ8HwQlSLCxmMxYpcqmg8Z3
	 2YOe+V/sDgT4kR3d6DSu9jPoqj+9KCQ8vqUAQtuMlEzD8POQN96ymmqL7PN6PSycjXr+e
	 KLw2YzTUCbq8kqEanK1u9ia/qXy69DtTGWrzk/rbqyEQGYbYMJG8IGG5MmjDhluVQlB2y
	 +9pFZdgeOy18RR/1yGtK3lyVSBS/2F5OAkHCxc0kY8NMw7wVDqSzVZFhFLL14U9pby/7U
	 or8Ev+2xWesgm2wiLg4UQcY8/SBMxbMu6IdCNR8a2MfCTYUTSFgRp1xYo5owrcZt7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWpt96l9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="CNe/ERYa";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1615B606A32D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 00:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1615B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWpt96l9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CNe/ERYa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaKdS3859597
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 00:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bEYWzM1JIZm2uiLb2vWUgQa4
	j0f/EDsKADGOICKIEu4=; b=AWpt96l9GBiJUyqq+m6/WV8aTgOUIwX4cGar6UCo
	Jh22VdG5A4YsBKeekOmLNINw/gbFiNlYFNNaQ+mZKGJgX23acJSACmv+wgMIX/JN
	X4GfronyqWKYMPXzNSmtSIooe1coG0o18GMUtikcupHZQQHyftgSDkg09cd9Y4cl
	CY4Two77gPgcCOG0JBSigBJ1vXYtsr5ZUJsfCz9oz9Gm0Zor6d6p/SmipvExeKNz
	kElf9usbLpyHUbi1dLs1idktn7siJAS6zl39Rqyfnah6fwz1vsAjXC0trHtDkdwj
	KM7wiIiNRwh1qtVX7LjpjNQquUH3Zl2ISv6hdRndIL3fuw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9nda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 00:06:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so36449541cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 16:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797120369; x=1797725169; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bEYWzM1JIZm2uiLb2vWUgQa4j0f/EDsKADGOICKIEu4=;
        b=CNe/ERYaqhZsbFGvFtWOq1qQrlYY22KHOLsj6u9zVShDggK3yeQ4wkRd269MwFwhKQ
         1leT+GopVhvcvi2QaftQA+JTADpePulVzjE5AERRsF7atg+GJ+Scu82RBXJCm8DFZuYq
         aj73PAmGiaMkV93mVvSt9Rqia6LcMB7WWF+5u3X2kuF4g8MkskDbDp6kiRuR1GLzL54Q
         FhPCKha5OFwOKJrrUU4LHowmMrMvuqrzaFNqWDVd4V1t4Vh+sng1jXJTzAAc/jiUShpd
         HlaTd6d3hvwZbAPnXENrfD8Y9mQx1+gwprw+EPOLYm675V0I158GEb7U1oJ2sQdLcczK
         h6Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797120369; x=1797725169;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bEYWzM1JIZm2uiLb2vWUgQa4j0f/EDsKADGOICKIEu4=;
        b=kMsb9YOZH2YmPmveLtWjptKDEGInwAf5fi/N48cO+lEBMY2JnOQT0CZ3DaWflYlp5J
         iI8s3NdO9364Wp/uav+tBwdAig/+lOSMgtQZxVvYQvKDi851aKSxX2xuX+RzzNckWrdp
         VQU3L3NCougaTVbbxiFx8MqSvOcEIXBLztQUYQvFc9sDkU7ZUSNxtY+gRvBfsbHs3bu0
         nWW6rlpcUrcncuVySNlKt9YWDe7VTDKKBFscTrGRQzB+GyYXQn7GLrC/l0FLZC1nqUBU
         +FRZPSmQMAs45wqnRoGoxHmzdc/JndjQSlDLxXuuEEFmiQhE+T5NlmSZWplc10Dy9TDS
         0Eeg==
X-Forwarded-Encrypted: i=1; AL+hErEjEK2ANFpNeanemcBc9XI36RERYiYCqMW0RaZBhgaV5Ne9245yvZLuCGbLwEomI2iV35RgJmZWXQlxGvDD@vger.kernel.org
X-Gm-Message-State: APuU4Z/5d/WUgyzF/Km0+RtI3e4LaFzb2i8n5LyTXceGOxFY9kV1HoKz
	iiKf3l5MXNuE7thdEbuKDISIfiv7/6cNYa0xSheo9yL+agjUWtlGmACcC/ulp4c5vDyLRKzQfkH
	slyuaQpeJI2eMqFf7LFGRZJe5OO38aEu4gbO9tvr3LSA33h/HGw8D/WyPe+qTE//8+MVtxiegYO
	I3
X-Gm-Gg: AZFdTZeA+aGHfK85mabEE5XKWYjE2qmOZgqnNrc4Y+fDR+8c8Zd1fLfyzDZYtMI3JQY
	6NKaH+EeyzUYw8Xv44LNUOcfekP8xgW7m/A+hS1gSHjuA0MSHh0qhF0nD4n6XrTnIdkIVGbKOEq
	f00ccQHwqAAvPhY7Cfsl2PMmmb/06tk+6OyqeSTtxoXxlGK2QIaNlROA3o6gVynFE/5Ugzc7ZOj
	nqxBJ+WgYG78dEpRC9sWAjowqeCLJ6HFmPSRdZGWYPZkXoJwB/SSMeBeFvKs0AOtvDOwvXp8Oqc
	Vm40GzTFrQBFUlg9ZfgfjDkfsFtpWxw67QWhJEEn7lFKt+ZuhaaWQpt0ADtK67yo+meGAtG8R9P
	dUBNdY/0Uw4UWqDQwbDLAqjsrEo7e3EmYFYwjvVopdeWItRmm3nL8ocEytl/oLzz6HTGvuG0fhp
	GXNHMwDERnGAbzcBvliVw8Sv2QcZcVhJ+R4F7vrdZ3rQPPmvEm4hAqpFh+UxkF4A==
X-Received: by 2002:a05:622a:1ccd:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55ea6b41865mr53809021cf.25.1797120368799;
        Sat, 12 Dec 2026 16:06:08 -0800 (PST)
X-Received: by 2002:a05:622a:1ccd:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55ea6b41865mr53808631cf.25.1797120368301;
        Sat, 12 Dec 2026 16:06:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bfb6bc54sm490751fa.34.2026.12.12.16.06.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:06:05 -0800 (PST)
Date: Sun, 13 Dec 2026 02:06:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 10/13] media: iris: support interlaced MPEG2 content
Message-ID: <db6lyxeku7nlknosz5rnsdg2aochvivtbetc3nse6lro7ldtkl@pkfs2b5qufd2>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-10-462f9b48d246@oss.qualcomm.com>
 <fce1fbe1-dc13-4b71-94d2-32bf26a2926d@oss.qualcomm.com>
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
In-Reply-To: <fce1fbe1-dc13-4b71-94d2-32bf26a2926d@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwMCBTYWx0ZWRfX9GQGiTbQ2F97
 vJREe6UoOftOTpPEgoV//FGUANQzy028KaSnC8oxyM3b+pSwoYpaf1TrTl+Vwk/9V8iTF/5BmTJ
 gmwM1AcqFYe/6LDMxPCE6SPPecaSFv6RXOsU+Z887evoq6uK94aB557Ih5S0Mnpy+Ebs30SlK8Q
 uzsWzwP+uCmDPB0oTMsZbDu28/aRkLDUBY0VlvGaZToRiGJu15cO65cMpCt+cVJ7F93+fv2vcRf
 f9aaCiFJeOc7JwPGpIdLh7cTX+WDzTy89T/2R6BPPkRWri8EOPW2eQDoiETXjnvruoxg0Iy+aWe
 ve4wpvVBuRzLaxSIlOsi+lVEH9mfh+uD8UjcQMnXL2Ls7HChVmuPzoHRi/SEwpMh4+vPLY6pBJr
 vqdvSMBCrawch1OvcUbCj94aSEao4cRXi/f31fWGSpEHqiOMyj42yAzA9J4BvKmmIj4hknqbdVy
 8SlLgqTWvfdVXGWBE4A==
X-Proofpoint-ORIG-GUID: lC_XsIFey8taUw628HDxs7wHd-dlTUdk
X-Proofpoint-GUID: lC_XsIFey8taUw628HDxs7wHd-dlTUdk
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1de171 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=kE1j9wUvo1Y_Z3LU5sQA:9 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwMCBTYWx0ZWRfX0zyssr+byTSf
 RQ2j643foSkER/gYnHFyecqUmdpF2JRNqj8iGXzT+7YIkhIwV4HuIZ6S90HG06YB6yNFTFfUXOI
 SOSEoCaYO45KVp9St+WoJrnmVhp5TJE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130000

On Mon, Dec 07, 2026 at 01:38:30PM +0530, Gourav Kumar wrote:
> On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> > The Gen1 firmware reports whether a decoded stream is interlaced through
> > the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
> > driver treats any interlaced content as unsupported and moves the
> > instance to the error state, so interlaced MPEG2, which is common, cannot
> > be decoded at all.
> > 
> > Accept interlaced MPEG2. Track the interlaced state on the instance,
> > report V4L2_FIELD_INTERLACED on the capture queue, use a single pipeline
> > stage and skip the bin buffer, as the downstream driver does.
> > 
> > Keep rejecting interlaced H.264: streams mixing frame and field coding
> > (MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
> > SC7280, even with all internal buffers sized as downstream does.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
> >  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
> >  drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
> >  drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
> >  drivers/media/platform/qcom/iris/iris_vdec.c              | 2 ++
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
> >  6 files changed, 20 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> > index b8414c6da2d0..5efbce4383c9 100644
> > --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> > +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> > @@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
> >  	u32 work_mode = STAGE_2;
> >  
> >  	if (inst->domain == DECODER) {
> > -		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
> > -		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
> > +		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
> > +		if (inst->is_interlaced ||
> > +		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
> >  		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
> >  		    iris_res_is_less_than(width, height, 1280, 720))
> >  			work_mode = STAGE_1;
> > diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > index 3195cf0ffda7..8de6d86e7c66 100644
> > --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> > @@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
> >  		num_properties_changed--;
> >  	} while (num_properties_changed > 0);
> >  
> > +	/* pic_struct carries progressive_only: 0 means the content is interlaced */
> > +	inst->is_interlaced = !event.pic_struct;
> > +
> >  	pixmp_ip->width = event.width;
> >  	pixmp_ip->height = event.height;
> >  
> >  	pixmp_op->width = ALIGN(event.width, 128);
> >  	pixmp_op->height = ALIGN(event.height, 32);
> > +	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
> 
> Only the format gets INTERLACED.capture buffers returned to userspace
> still have field NONE, so G_FMT and the buffers disagree.
> buffer field should be set to interlaced as well.
> 
> >  	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
> >  	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
> >  
> > @@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
> >  
> >  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
> >  
> > -	if (event.bit_depth || !event.pic_struct) {
> > +	if (event.bit_depth ||
> > +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
> >  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
> >  			event.bit_depth, event.pic_struct);
> >  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> > diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> > index 771269e705d9..fe702ebc4409 100644
> > --- a/drivers/media/platform/qcom/iris/iris_instance.h
> > +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> > @@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
> >   * @metadata_idx: index for metadata buffer
> >   * @codec: codec type
> >   * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
> > + * @is_interlaced: a flag to indicate that decoded content is interlaced
> >   * @last_buf_ns: start time of received input buffer for current one second FPS window
> >   * @frame_counter: input buffer counter for current one second FPS window
> >   * @frame_rate: frame rate of current instance
> > @@ -104,6 +105,7 @@ struct iris_inst {
> >  	u32				metadata_idx;
> >  	u32				codec;
> >  	bool				last_buffer_dequeued;
> > +	bool				is_interlaced;
> >  	u64				last_buf_ns;
> >  	u32				frame_counter;
> >  	u32				frame_rate;
> > diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> > index 2d5052782975..6638a899ea31 100644
> > --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> > +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> > @@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
> >  	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
> >  		if (vbuf->field == V4L2_FIELD_ANY)
> >  			vbuf->field = V4L2_FIELD_NONE;
> > -		if (vbuf->field != V4L2_FIELD_NONE)
> > -			return -EINVAL;
> >  	}
> >  
> >  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
> > diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> > index 737ccad68314..8ef3aa068c0c 100644
> > --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> > +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> > @@ -241,6 +241,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
> >  		fmt = inst->fmt_src;
> >  		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
> >  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> > +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
> >  		inst->codec = fmt->fmt.pix_mp.pixelformat;
> >  		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
> >  		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
> > @@ -280,6 +281,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
> >  		fmt = inst->fmt_dst;
> >  		fmt->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> >  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> > +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
> 
> It takes field value from userspace without any check, so G_FMT can
> return value which driver never produces (e.g. ALTERNATE or garbage).
> It can also overwrite INTERLACED, which driver sets after source change
> event from firmware, with whatever userspace passes in a later S_FMT.

For the capture G_FMT will follow the driver's value (and capture
buffers carry it too).

> 
> Could OUTPUT always be NONE, and CAPTURE always follow the interlaced
> state of the stream, instead of userspace input?

Forcing it to NONE breaks GStreamer. v4l2videodec sets the field on the
bitstream queue from the parser caps (interlace-mode) and errors out if
S_FMT returns a different value. With OUTPUT forced to NONE, GStreamer
MPEG2 started to fail on all interlaced vectors on RB5. For the next
iteration I'll let it accept NONE, INTERLACED, INTERLACED_TB and
INTERLACED_BT on OUTPUT (everything else gets changed to NONE), so G_FMT
can't return a value the driver doesn't support.

> 
> >  		fmt->fmt.pix_mp.num_planes = 1;
> >  		switch (f->fmt.pix_mp.pixelformat) {
> >  		case V4L2_PIX_FMT_P010:

-- 
With best wishes
Dmitry
