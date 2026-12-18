Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595111;
	b=FiqDbUrBxAZfBI0L0mjodYqWCsRe+bIs1Frlnk4MCvSSGs8TqlwjU4xWetOUSuEuQM2P
	 oBo+7rKfI0oOKPNs4TBn2qeyIliScrDe9WfYDHsvTEzj/dGp45QvS4AVoFIQ2QBsZQVaM
	 xv8whtgg0g9jIJ8eHL1NrO0ILatENkd3OZEqgEJJ2a+FZG6HGmAE+p2ygg8H0kjwnlbpa
	 YjAML4gZnbNuQRGYpfR9++G3nOb/czuHdjTCR53fJ64Riziw+eiXVaBg2AmYnJag9JhaK
	 I4troTphxjtOf45MTfMpZfbpOvOtZrXJRKhCYyrcRe0YMOO4n3wz4LtPlukIpC9moAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
	b=DiVWbQGJCq5I7xcjRBebSabZvz/FhlgKpyb78KeHGCSwnm1Vb4b9+8dK2AlxyINMoyE4
	 z/q8vv4ZB3PC3jywmf576d/gKN6L876EWLEBLRkSZFomAHgsRzW5bykll/BjOp/sPNDq1
	 Mc6mYK9qUAEK3NSR7vJkiZPgqqooGMAoBwJgl4Unvw0chWmGWVQYuo5PoOhWOmhnSQeFk
	 UQ+yI9EEa62kvx8cX9BZYwwTmh3BYFIfBJGBEOWevDuRk9wD+wTboFgkFpigPQGDFq1Kr
	 G3zmI7an/gVRSu706yefTEX7jESYxEyoaYc+6L0/KvH4aZgQjkbkj1rDxCNtgrPMn+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNi07IoE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DlEGswar;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA33606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA33606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNi07IoE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DlEGswar
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdFq471305
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LC8XQOjbC3HUw2y/Sw5R1F6l
	DoUVcy+OQ0qiQe/SKC0=; b=DNi07IoEhi7L7r+G2/rMQxb7ZWMMn0tu5gD6BMPx
	KFJtuWLXjvdA4uknsRPfPiQFYA22X93yIX7t2bjJdPAjwHaCoSTjLDC3S9IAMy9P
	MjXZkEC7KXQe0FAn7uxh6tqNcyHdxC0V0ho6KTzaUqgUfCk0aiTkMpeLYB041O0A
	yzWm3EuGIlV/XF3Re3SiNGh7Zc2l0puodwBQN7ViI8/3zAxRtlOwO9YQXALJTEr0
	9hDKntSP9UYhJrHY2arJSyNAuFW3RPg0g8ducrwfl3WJ93MpiZnL3RKSwKGWN0Uv
	NZjjgYsbnf3EMaI1FzJrybd1FjFRGZVVmTvIcfNh51bTcg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9twp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso433903785a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595109; x=1798199909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
        b=DlEGswarupTD573T0WQRUzB2sRvxkXWBtn8tV0pd/TD+AH2m7LPkWB7Ckl84jaigK1
         EdDrhN+YbOzwNLI4MwAZk6JricgmdW5cdtORuamCwh93LEAm50miE8TZwwnuvTdzOo35
         4rMxOwBryld4dXzd+36z6CzOD09BL/BlYRN8Ifr74Eofmmvck4FRSIO6q+0DyPHSbQez
         /ynKvZ79HQzdKYJj3zmvwwVXf/Bk4TjtgcSFPOmHrqtx/QEauozYvKb9hSLEiZbjSW0N
         xiRj316pQhrBnlL6hDLj/w/EeZX1SvrAq0iRUjInlx6cOxUuChKtL5sLKr3UUChHsRb/
         bSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595109; x=1798199909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
        b=vRrTHmoA69xO/oWArOPg9XpKSGWQfoESpg5bbzhASj4EqjiXH0VoagbOmOnCnS3gDX
         yTTcV+EbmoQrY/bB5wqUqyRt18q0W4ce9K9uF7TWa//yjnGJIdFL/i/qcWL39QE2c+jF
         0qEwIuI5GKlWf5Feah0Huv+x+XdPQsO/7T4qUM88vvJsRSSWIF68P+3nM3prRNfOPef2
         OSAHrDrYx1ShmCt7+29khr1AF2sd8/ZTigDgRXBIhemSV/pDCfexEN5gpGzpdbZnXsdE
         hf1ri0VM1FBN4PWxWIxT35MnfuoZYGcYC3a0SzJyh3aKHxW8A9MyZirWg0jgBHx3tpl0
         8npw==
X-Forwarded-Encrypted: i=1; AL+hErFVTZJWwqdW4Uetz+KL14ZTEDhz0enFNzCEcsuUfNJO5cAa5lKWP2xKJQaXxee2XFxTS1ZPybNmdKhXviS1@vger.kernel.org
X-Gm-Message-State: AB4q+uHGmMRXFlfWCeLaTyFnMS9+rdhX6x5yS21BGzkuoYnJObX9RA65
	7GiMd6xermjXNQQMsQQ8QjycocS79uOLyj6bY7l6nROqnf6haoyzAfIbWC48dHaUt/9xsea/QGH
	P1z/osJw0lPC6kpfqAyVdOXvEJun4qGi1xSjhVdhUe2uThyfveXEWPDgRmIi9gseJFe+S
X-Gm-Gg: AZFdTZeNnoWpIFigeFl4QCo2gJVM0cnYyDmbUwMQoUJsktTIoxAklcKnmM/IVlQ21jC
	6KGn3vBbnVIBAVhNBqOeF8Mp013jQrAZBek43KI96h+FmqB1m2x3wUGVfTT6+XlQ20gjalqEcvn
	S6bGmKIHPV++gdrFrMpZVgmLIu23+8fOdLtDxq8qG13SzFzHbQDqaKgD5PgBFH7k/+sfCe9AIKH
	vXyBb9pEoz1OswRbSJLtDBhnKmF9E8/UEHNGE/R0YhuzwUOrEBnJlb8lXEumwsfRXo/PHtbe7rn
	oLw5+CsEtXqPKmt+GhCjgr3ZLjfWABztWO11wOdf2o8OYKryrWuYz+Ld4y1oVVLhh9xfEbMlIh/
	mw6bDP7oLeb/o2xkxYLuz9qruZcp8fi7lQOb7PT2iumW8EzkVhD3raSfwdNvpm25QFUpdUrHOJI
	dMJW4ksqGKzm/yB+L0uPBTYf9IQx6Jfz+HMfLKqCAbJAhLEXCp74a0BEvmncvagNCHJQdmd/yE
X-Received: by 2002:a05:620a:c42:b0:944:2e2e:69cc with SMTP id af79cd13be357-94f12b9fbb8mr932610985a.49.1797595108983;
        Fri, 18 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:944:2e2e:69cc with SMTP id af79cd13be357-94f12b9fbb8mr932607385a.49.1797595108529;
        Fri, 18 Dec 2026 03:58:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb95f581e7sm10464501fa.9.2026.12.18.03.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:58:27 -0800 (PST)
Date: Fri, 18 Dec 2026 13:58:25 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/11] media: iris: boot the firmware without TrustZone
Message-ID: <7w7bsfi7hkghrnfjksjk5rx6eas2l2xjzt3dehdlagrxpqacfu@niarv5bbdxrh>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
 <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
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
In-Reply-To: <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX1mWHa4cWlJ/U
 QAHJ/4UUWO03EsWO1D1i/LhQ95WTCeIcyzSFeF6wy8Wuyp1jFWhYjEPMQgQsjCHroMYjmiUdGam
 HMwTm3bc1+/xVBIU/susFZMT9CwkvWQ=
X-Proofpoint-GUID: A6sgYlO-14-pt5pBZ3gSpMsNtZFXCyL1
X-Proofpoint-ORIG-GUID: A6sgYlO-14-pt5pBZ3gSpMsNtZFXCyL1
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b251fe6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=7xvfk6xIyVwDMuB2cygA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5xC32hjJeRma
 YEiyXK93NxYhnFYvF67tW36cZQDIM2b3qxh2eAhrYrGue6USVP98hkK0XZmCWznTtkNYWSP16n8
 q4pamwLO7XXH2/oTjJHXmet0lb4rEZFztDxPa7E++eenABvDaOvTGPkxnv6iL8TWIcNCPuU6y1i
 GQ0iQ3I4FJomEeACAOgpTPodpngw0kMY+2XAFLVLK/UNqF8RAww5CP3HY4kRMvrnrXdgggNmv5V
 SO7tT4fjn3kM7vYRyyw6uPcR0kZoPZdfPVkSOmPUheO2Fupo0TNIaqBHGoDhthTQEbBUb9YUEx+
 DODnNZJMTKZZ1Ry7lqAVDTYugDB1wQWCaU3YcFKNmkZFaFTgmupWTSL9TiF3kJpz1D2SVQSGT5y
 WTK3bhjsq6dRRGPqF25GPGTaCBdo6+oTVGfRDfI10URBOMbH2dJta9eZxOgiytt37PswKk03N45
 JKHa990jItVNHiwsHWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On Fri, Dec 18, 2026 at 12:35:11PM +0100, Konrad Dybcio wrote:
> On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> > On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
> > authenticate and start the video firmware: there is no PAS service for
> > it, and the DT describes the firmware's own IOMMU stream in a
> > "video-firmware" child node instead. Iris always loads the firmware
> > through PAS, so on these boards the firmware never starts. The Venus
> > driver handles them by loading the image itself, mapping it into an
> > IOMMU domain of its own and releasing the firmware CPU from reset.
> 
> subject: without trustzone involvement, perhaps.. or without PAS
> more generically speaking
> 
> Also, this one should be placed before p7 which changes the default
> driver

Indeed. I'll reorder the patches for the next revision.

-- 
With best wishes
Dmitry
