Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585105;
	b=HR2z7fVWzHJ0dj50zbxDc1tAA3P79FdwmnkjHFSj1IPo/aKjLhJXhk+xCpD5XbyRqGXQ
	 lceVz+J5j6dQiH9EOVEbW/YFO8aV06iy2M/wyO+LlEHQEIcA0s+KflgxHqYtGpJVBqc5W
	 8+SSKnk8i/pW9vE/O3YeIOwm+YElH4ySN8zr9szQJZufN8xZTXoGunzzsA4xkAlsX93jU
	 hnpIaxSn0X8DxwqTen2JyppyVOpAWzQsrq/Do6gpNHoG3oSr75JCPBp1UAodPYkO/ZE2t
	 VoqlVk9tQkaIvixeffcNFX9U4E0SBFe5CjdNNQd5VTBK3mliTUOWkrgM0oNFCagJXrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
	b=e+dfd1nc/KowHuLLIPu8UPJ6GOqdiufWlSa6Vk7OYp2bkyxXjWd3hGUS/o8qov98iSj6
	 1FjYXNcJtUvHHKpZ3l2qgWU1clj+doLmRmhvDJ2n5/+7m1vwEmN8fd51li8E646ANhMjf
	 F1kn3FJsKOAaoDjBGq5GttCoGEx0Hz2Q+kpyUnz7PHrgHh0TI27EDd2YEkXlrvf9RFIQu
	 Sw+MdTUBci2IbgidsNKUyyYCMknRCyB4Kmz2L/bVmwplFfpOi7Up1PzZJgL6yuYRUHX6q
	 z59k6WISOqYS7RBqoLR3NJ+ekZio6+rS+Ic6nxaSJz9VXgRuiFNw5IV+32IHGrbkyhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3qNY2TN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="N/ZKaVvl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EA0606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EA0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e3qNY2TN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N/ZKaVvl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB9V2015670
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:11:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=; b=e3qNY2TN0RWaucXN
	tfSVdXJifmaNVlKlpv5gefqNVpprcVY9PlDxvJo24DviUmuy6zYl30txn8xOB0Ru
	6bvRodxyO4dlZKAVcQjcr8bWyNnudywcuUQZA0fs8r6YCqHCld0owyx1WTC6GWB6
	aLkD3Cbr0Bs9sA9gmy0ox9VS1pgAisyv72jtTcRMQy08SnSKUAud/XQtrsudGgoK
	XncMK1gGnmYyWxja6H3BbZD7IbP5y0hmBvjCLAQoexH0p/KVJnyPiWjGEiGwlPZv
	+ANlE745LjsndgFDrJQE1S997b2bS9936O+TW1+xiB9xIII5ta9zutSnIVHaK6eW
	XvMkKw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aavyy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:11:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so98155785a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:11:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585103; cv=none;
        d=google.com; s=arc-20260327;
        b=stnMlmY1r/PT94+eLTL+cVkb0a0cp5dpF9JY68dYNaghdK6R+Cda4vgNb+bIuCz5sH
         mbKs6EACKWa6C+1a3gBS+nw5dTqVkvyecPckhHAqaPpuvALuAETtxUKLMUN1Ly0jjUdK
         M3rAbMK8cy7YCtgk304b3y8TFUrielX2AGUtMnhaYjNXPK6+O4Oy/KTpWrmEiTD0jrMW
         zmFY97U0XYWYvGc5NnYWxbWwCKXaTcBK+XoUGwd7EEZzlSAjooOqgYqJJVYzrnSd7Sgi
         gay0ZIIvCjbreXWlZ28j5gONQFnpe164e+6rmg/h2arwnrSpPZTEYjEquwgY8GoWZue1
         RXQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        fh=OFsKYv9rDnCxcYgsKGXZ0P/L1wYgSu/6owG0CbX1bvA=;
        b=luJm50YlPglYymAPdtzAw+4/dn7lqV93vp4a0DiE9TSUeT+iZO1a+sAHBG4LWYe8hx
         dO1Syb4X0kUFAi5kCF+OxsXO7rbz9PvpAbbeA7SA9Ab40W29IJ2Y9FZVlsYLvXmkJw+h
         dxYMqRDJYm1adDdNTa9fHF/FtsPZE3vPlq7Zykj3i5d6OELj/206TzM0b+MATaauoZDh
         2RUp7GBRrqQHsU4UR98cqUTZY+mAHi+yWyPA92IFNJUaN4PJmBLWpZZr2jyin7b/X6Hq
         OmAsNN5X6xJqA7zTduJPU+/yw22okRvbcoYZz4qdTvMBZBKDRagbiayNzGe2SFl+DMTP
         az5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585103; x=1798189903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        b=N/ZKaVvlWurwTMiBzqaKwC4ftb4tj8SK+8oq/Q4kiUdLm65H+I8j2G1S3/Hc6OOZcC
         ZhdQwaAUIiAXNsYvQ5EPKyXEQwFd0EuDRHNLSbyqrtzC2XBWwn8xDb4YruQCYmSFMSSi
         DTyzXK1CjWLQwVqcNcJuvPDlZuQP0A0eKF1+WglvKdQVsyTc3QryWdQlqzyygwg+CYTh
         9ciznLtkeLmNKpcpZfBttdMj+W3kjJyu66VtY9UhOUHjL5A1ygbCU7N4RLqMBtyj28uO
         0TYYQF5gLiCdWy7wzUjDwNNPtDpMoD1iZvcCwluiBoGwIcIcmO2uyvNrJyVw4cXoI/p1
         T8lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585103; x=1798189903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SG4O3WQ+Tte//0Lt57aMkWMLeaT/QubCicIlRcqNDFs=;
        b=Z5Rdm1mYusmMqUD28AwsQ8bi873yQm5jlmHw0jhvQ3cZpXLl7D8BoV8L90JNvWqAec
         NAIirOCjHY5OGS8jRGzCM3blxAoIUMXuE5rwOLfjoDTUAgiuGb7noqzWWOxiXuGvXQwO
         pltO1jbls4TfRod1Fr5KsG/LdsXBems16z1C/wISGBZDCptMdIv5/91trVjad+neKVh0
         +IHMzewExXCpU1Z1t3as5B3buaTC8MyfWSAZSUs8vW0cyzUh+RakbK3mMRcZ96HzAdxX
         MsuRekk6AN8li9CC9YCuxXLnYSUuqr0qVbX6up8G7C0l0IaXIsJNbSrVU4oMlPAy8eml
         7k7A==
X-Forwarded-Encrypted: i=1; AL+hErH4uxOZiWpxKsNtr6rcjlY4voVPb1neDl6/A+2TaicCeOL81C61rdaMyWxUFYrZBiR/Hzq9TPjM36WVi18W@vger.kernel.org
X-Gm-Message-State: AB4q+uGksEW1sxsKGu1jGGLAzGoiwOV143Mt5hwsufz0cRKnbpZ4Gxlb
	QdAV5hzKbGwdyivWjs+JIIjN+as6wm6txKo/lPuaB740P/0JpapES7dXYBO5BJuEe0kLETzHyrp
	1XlZgOVBtbW04XPp7rxDc2eWc93oXAM+JKkse0Sprd4/EXsQb7yPb+hMKe/3ruxmAIHX8R5m+Uw
	bP7PaUuniP4EKuWwDXvZcAt5lTEYIpvkeWF25IvPzOjkE=
X-Gm-Gg: AZFdTZcGQybqCwL0Z7YRNB3V3pC6suAtu06XeJFYpAbCQLiB4HvVFwk9+6O+NpzLB2V
	O4tG7yKpojmi+9KoHmAOdUXNb/SLoA+lZ/k3eztxem3WuP0Uq8dT2Cnu+WpregRxpl89irv/Jgs
	bR8z3tKffUz9m+ZT/Tp/1/nEUXoGgLMY8zLu4SJVNH3+HgN5AThB8KO5583i2ZlEwICmHj4RdKk
	Xs4AsjS314ofl3Ve0p4km/EY+FPBHKxeEjQbHFs5qryA0hy6s6SEK/oOi/seXTdKttgU/enP85h
	0V1Aqt9baYIws0JN2oIKDBYZyCyMx6sZMtdT3Lw=
X-Received: by 2002:a05:620a:469f:b0:93f:2bca:2cf0 with SMTP id af79cd13be357-94f13843517mr874006485a.35.1797585103473;
        Fri, 18 Dec 2026 01:11:43 -0800 (PST)
X-Received: by 2002:a05:620a:469f:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-94f13843517mr874003985a.35.1797585103043; Fri, 18 Dec 2026
 01:11:43 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-2-e8a9a20df636@oss.qualcomm.com> <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
In-Reply-To: <1c21eac0-09b2-47b0-9f3d-aa92a795556f@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:11:32 +0100
X-Gm-Features: Aa3M54oSbsWVxYBHgi_qpUAPg1GmwRx-PlIz0MyDSScyby7Phs25cxvSGx_95aU
Message-ID: <CAFEp6-1s2Wuv70oKCyOnDhFNvdKTWwJMPVV=fd2DGUtD37ao7g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] i2c: qcom-cci: Do not disable the clocks twice on
 the probe error path
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>, linux-i2c@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24f8d0 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=kFkW_AfBTX3Hh4MCa-AA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXxBMPtn2F8bxp
 kL1hoiTLelFCys9Xl0XFDg7jWEqRYdC6tX+6qaRZNh08vUskBe82BUnXQfqWIbOUT5WryPDYntI
 kHA7ucJNKNSKwPAGHuHTMRnxBzrSOKk=
X-Proofpoint-GUID: GQyaX1GearC6eenJNIConv3llkry-Hc0
X-Proofpoint-ORIG-GUID: GQyaX1GearC6eenJNIConv3llkry-Hc0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX8yR+hG5W0dps
 rTgLZK4BtOqITgMg51khWb2rQvRJumoaaG0k1ptEnsGiO8iF5OFWG1Azj/xD6cdoFhtfNozOadL
 FMPmbe2Fk+zIQk6xmnaR/HyZQZamkmsuTsIEzRgHjLZ2zpEyCZ6F362R5anwYGlXlr+iL9rjmfN
 PoC5Y1rwLq0xiAGWd/b17Rh9sCOX5zIxFBVGeT/KEPsHyuasVaWIBLMGUCn6TceaO8ZjvXy94Ya
 J9brpBkoKLqUNX4U8onfsHeVJzxnCLa8vIAbJn1FwQl9ZHhqcfeIazgRIfBcDDYwVJ4fFg57mWG
 1IZCMfAgBWQEUVpJALg7eJw1TCg4BbGPqW5G4yo08uu+cCvIe9Fh5lRChkQHIOgsNGR53XPEqA5
 i4m/f7AI6t2B2TofuXPYMnWO3M8d1UKEgM/m4fvuf+Mect2Jz6tPpM+HTVivRexS+pabgTQj71j
 flpe2mSJJ8dnmBa/3/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

Hi Vlad,

On Wed, Dec 16, 2026 at 9:58=E2=80=AFPM Vladimir Zapolskiy
<vladimir.zapolskiy@linaro.org> wrote:
>
> On 12/11/26 16:16, Loic Poulain wrote:
> >  From devm_pm_runtime_set_active_enabled() onwards the clocks are owned=
 by
> > runtime PM: the device is marked active while they are on, and the devr=
es
> > cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> > the device synchronously and so disables the clocks. The error_i2c path
> > therefore has nothing left to undo and must not fall through the clk
> > disabling.
> >
> > With CONFIG_PM=3Dn there is no such cleanup, as
> > devm_pm_runtime_set_active_enabled() is a no-op stub and the clocks sta=
y
> > on for the lifetime of the device, so the error path still has to disab=
le
> > them itself.
> >
> > Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/i2c/busses/i2c-qcom-cci.c | 8 ++++++++
> >   1 file changed, 8 insertions(+)
> >
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..b4e54249eee8660294a7a04=
28b9c3090481e8436 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -805,6 +805,14 @@ static int cci_probe(struct platform_device *pdev)
> >               if (cci->master[i].cci)
> >                       i2c_del_adapter(&cci->master[i].adap);
> >       }
> > +
> > +     /*
> > +      * Runtime PM owns the clocks from here on and releases them from=
 its
> > +      * devres cleanup, unless runtime PM is not built in.
> > +      */
> > +     if (IS_ENABLED(CONFIG_PM))
> > +             return ret;
> > +
> >   disable_clocks:
> >       cci_disable_clocks(cci);
> >
> >
>
> This change has a conflict with the other change:
> * https://lore.kernel.org/all/20261210-cci-imp-v9-1-2c876d45ebe9@oss.qual=
comm.com/
>
> What is important, it is not just another merge conflict, under the regul=
ar
> CONFIG_PM=3Dy situation devm_free_irq() from v9 1/7 above will be skipped=
, and
> unlikely this has been intended.
>
> I'd recommend to join two changesets into one to exclude the resulting ne=
w error
> coming from two fixes.

Good point, I will join them in a v10.

Thanks,
Loic
