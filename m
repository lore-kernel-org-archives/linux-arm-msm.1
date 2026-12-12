Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099164;
	b=O25BlJOCEBNDKaTDYLwuRl5emAiERiFQTbWC/uqPbkA3QBlXinmItxvdGERrwYqkGadr
	 iEZ3zwP2qGP+pWZWtY3zvGVrqUFyw4HFJWypkVgWE7QCsTBDRgvZdlMCWWAQJ0Zl4g92n
	 3Vjt6m0+npHQsp7XllihEc7fMe0jmzNAi8Pnr8QclDViuVjtAN1TFDZE73C8WLirOAa0v
	 YLZfqmvNhuGcE+34bQxccWurP6WkoxZM952lKd/cG5u+06TYBag5SwhMTUsB0WUyJ2Lb8
	 qpDWP1NVyGJoEi/jnN0Q68a0nvwIbjvo20lz9uIHtQWpCxvcWahuX1dpF7qGuz752IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099164;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
	b=0z6fNPk8rPQw73TpVp+d8AjH2w319yDONBH7YZzv3dCjHJGdYNU5K1Wj/YAAoEAn2FXx
	 /fi9C0N/F+jOr+twR0Sh4UbshPhq4JEHEcwDQBqk7rCN8Ve4xHF+AnnT9suoI9o05diHB
	 FAfYgcAkklI6QZJvoV2DhgYtCCz3rXce2VVrEL/kFJDMQ+IBXXrzxIzOhAd4ew/98tHre
	 wKsLqKPBMHyYkIJ3vgoo5gSEqYmTIxUSl29+3XXcHGmpW3/EXwO3FqlF+yuuUhTNw/Z4d
	 +0PFFRwQp0vjhRLffrNeBU25Bm/yvnSGPDzhZwZIO8q16RQn/cM+pvD/TEyvzsTCz9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTr1dBRz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy8Gk6y2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E353A606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E353A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTr1dBRz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fy8Gk6y2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58eDY734320
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=; b=iTr1dBRzZOBRFWeg
	D6ZszMOBzta0QVw5jQFWwxIGgh82igwwkY8kFpBprFqvUnPH5mykbEGxuQr2CYWs
	zQG74yromET/mpdf8XCPNg7FtIBW7OqciAC8c6+Ji1PwAjVl105vN2+SrxW3Kzwg
	g+J9Drdc69UfiyOAsc5NlA6W7gISzpWz32OAYzizS0KA5gGkKRklSZUA3nUSgbKo
	FvbGT08YTujsuDGmhgbui6vZiw+XuWUZY2i9ktQwWa4jU6VZnGXf6vSy87iRnx2T
	jNjv+ZVL5Ln/rTvG0HMkqp2veFydwhYLo+HvNuEhquY6/bMFdF6S9YbLpFP3dKCZ
	kDTPfQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqs75f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 18:12:42 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-91b937ecbb4so33260936d6.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797099161; x=1797703961; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
        b=Fy8Gk6y29mka/L+EvsYHUiZtzbmf1/K1+vhjlp5YYJFyk2yjTEO+xshTwh4unWb0LV
         6cUXXCojPQfyQ01aAf78aWR7ticuFuaR1NtVkoPAWVwwrhmoFGftR4igfMr+zAlzRjFi
         u25F42SMErNMciGilsw19Be+k6g5cHacAyVviRgcCaT3BfdSzJXjE51iGfsHJG5lC8Lh
         4a0GgMsicXLSGYyDxFDYB2JXLVR/qNwJ72F/bLrwVPVgLXkdmLG4u3nHgfzlbamygNsK
         tY+NfkN2oYdjsMvLLM+dvstzVdLpd7OYG5YBYCgx2fotK96Z8fmKDdkk9zwVZBR7/2Xw
         kf6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099161; x=1797703961;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lkiYfF4GMc3d1POj1KxBaWt6OMKGv5hGGIAY4YEY2Bg=;
        b=a28WtfOPONTK+CcjAcwPahbjhbTJ+GUqt2XUb0QR+OnQckO9b8LItHREuPKODPjlUn
         TEl8Cu0eI91ehVSAzkRvEYzfwruFo+gSLXdnlahgNgPbveI1MFXSPBH8x84PTo1FMRWf
         a8Hq6Yy2kneeyirQc1FdrYTmbr+qJUZroaV9d+p47uxYvfVmaPp96UuDeF0apqmI8juO
         UjZPWuPVXCHFR3+8Latg2YQaMpFCCmUwdTZ613rM+PGG48P02j+rLrpQhZPh3rWoAXlB
         ldFTD8gfJXUiprpjEv8+tWIXncJCYac+NN5nZg3WnCV2HKkYMIJitGG44FS6v3ezbrxE
         5EMQ==
X-Forwarded-Encrypted: i=1; AL+hErGqsAaB1CF5/QIRGuNzV+1cqZRiELnLxnPwIhSSvXCpJYEDkifsZEErQr45mBwXdL6ugpIV3N6ygwImn0Mw@vger.kernel.org
X-Gm-Message-State: APuU4Z+jPjiONFU3q2N0eEy06KngwGnDepT0RrKOeDd5NhS1DLSf99Q8
	xmZ+HCoaN2Cqwq/SvNiRU0Qzj5XhL+wcFVPyztB4RjJjMnox4uYf0G8SFBJ/iNg5VZY5RAYYcZY
	8gxQfo0wk5B7hT42R9LP8eyEG4IJk2st7Smf3Ncgk4QowdbTYCWYP/07JWE2HVuHLVeXzg8trgR
	z0
X-Gm-Gg: AZFdTZc50OO6kEEXzDdj4lho9vDQyX9DYKGHjlYecFFQ2iXUrt5bVkl+/aEZdMkz8+M
	QwwWzmjyhH7fiofgvJeW4cjSXf960ytDBD85dgm4ROWKm4nEW7rDPd0OmhdLhEdnWIjahg/4NNw
	rUXVGHdEixM6BnxZ67MTOn4IQrFTLVmdYG6hUO2wRbbr3z2cP2UAIcwC6hIZHL/knrSqVmK2K5t
	6bW+RLielSWw1uxM4xvVwyArbSDoAJ+ED2W2pgnuIY16VFyTFPZvvKdJzEI0974EIXjNXoHboJJ
	p6hPAkXaMN/WDi9nzZmXEhOa0EWfnMJXaME8qX60+DkB+LUNgI9Lgj/IVIF8Gs8P8awXLj+PaAk
	1UVvPXFPNS1E++s5cO7dkQCFmzV4QXmEES/Yx4MFIexKjaj/R7sBcyCqdkD1YSwFK4pskFn8hri
	D1dwjKl6hoIJ0PW5aBIdG84Y2oeblAhzZoljCb6d1TTLWEX3cl6/t6CSDd4QIdQg==
X-Received: by 2002:ac8:5992:0:b0:535:2794:851c with SMTP id d75a77b69052e-55ea9d94f9amr32104851cf.39.1797099160912;
        Sat, 12 Dec 2026 10:12:40 -0800 (PST)
X-Received: by 2002:ac8:5992:0:b0:535:2794:851c with SMTP id d75a77b69052e-55ea9d94f9amr32104501cf.39.1797099160451;
        Sat, 12 Dec 2026 10:12:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13c7esm235174e87.11.2026.12.12.10.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:39 -0800 (PST)
Date: Sat, 12 Dec 2026 20:12:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nicolas Dufresne <nicolas@ndufresne.ca>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] media: iris: sort out the 10-bit support on HFI Gen1
Message-ID: <irlapietufglwspmz3r4cgkgxoyuzwh5uomvvf4kdyyu7yhhog@ukcxbeibfbej>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <55da4e709ffb199b2e3e661cc81459de0b7d1261.camel@ndufresne.ca>
X-Proofpoint-GUID: mds5EWhEV38SCrgmhPdPHf14rjGQa9GG
X-Proofpoint-ORIG-GUID: mds5EWhEV38SCrgmhPdPHf14rjGQa9GG
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d8e9a cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=sG__LmZMd8-NzKpndacA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfXwwoss4XuvJNK
 0xl8fGBrLPOBR7oKsEwj47QtS5wGLabf6LP9CuqnnoeskMd8lvLcjeKn88SMvF5mQ86KY6uml0R
 PMa12Icajd33p9GWuuGfzl/5xoZedMw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MiBTYWx0ZWRfX7jq7e/ATzdQl
 BVyrtr+LRCMBAk4rT2a16Azx0F+x3brf4JbFbSz0xlyifHIZ2JVeQLYwG+25+d6yM0yHrxEhYfi
 YZBU2+DgvXO/kMUarHRK01ENzA4ufXLfXUOsmNlA0/NfImpIiHFve37W/pli3Pfwb9qeoeTh6XD
 788WY9QPADXWfe+ctAqUwsEoYkG1ZXYCEMSbf9k+ZEzgmA2cERSIjJ5erkfOohP1oM48ye+QqQw
 S6UgW1wsJgiRgkllIYuhD1OjPy5sDcxQ5j5tuo8Xuru2C2WmL7TlURReFkBmIG6igqTM/ue8F0i
 qmIPpdvigPbbVqaSGzvfryaF0ibTm81R4HfY2NU2CkwfiGk78R+iRlDa8CKHh7kRqEsQKVn7y+r
 J6e7kjr5NnSOg77Uvlds9kmEHP9PGvOB4IBeyiD5z8VSvXSq55xOa7k7CMjHLpkmwPonSPDWKOb
 cUg6noM1xLBOGkpFXxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120072

On Mon, Dec 07, 2026 at 10:32:45AM -0500, Nicolas Dufresne wrote:
> Le dimanche 06 décembre 2026 à 01:09 +0200, Dmitry Baryshkov a écrit :
> > Implement missing bits and pieces to properly handle P010, QC010C
> > (P030+UBWC) and NV21 on HFI Gen1 platforms. 
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> > Dmitry Baryshkov (5):
> >       media: iris: give the gen1 encoder the visible frame size
> >       media: iris: decode 10-bit streams on HFI gen1 platforms
> >       media: iris: add NV21 encoder input
> >       media: iris: size the encoder buffers for 10-bit input
> >       media: iris: encode from P010 and QC10C
> > 
> >  drivers/media/platform/qcom/iris/iris_buffer.c     |  4 +
> >  .../platform/qcom/iris/iris_hfi_gen1_command.c     | 80 ++++++++++++++-----
> >  .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  8 ++
> >  .../platform/qcom/iris/iris_hfi_gen1_response.c    | 34 +++++++-
> >  .../platform/qcom/iris/iris_hfi_gen2_command.c     | 38 ++++-----
> >  drivers/media/platform/qcom/iris/iris_venc.c       | 91 +++++++++++++++++-----
> >  drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 36 +++++----
> >  7 files changed, 218 insertions(+), 73 deletions(-)
> > ---
> > base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> > change-id: 20261125-b4-iris-gen1-10bit-fdf18085c4e6
> > prerequisite-change-id: 20260708-iris-vp8-8130cdae989d:v2
> > prerequisite-patch-id: 626f96eadaad3cbdbb42fb21afbb1bf84deb3c78
> > prerequisite-patch-id: 4bf69def16b7dba300d296532d15e98e249d3a2e
> 
> [ . . . few hundred more ]
> 
> Seriously!? what is this based on?

I had an older branch tracked as the b4's base-commit.

-- 
With best wishes
Dmitry
