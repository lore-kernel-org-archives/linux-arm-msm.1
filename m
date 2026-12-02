Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206562;
	b=5DTFKUmzMVP/9Hk33QnZ2WThr8g1yoSXesNYGM6VBdMM4yMZBlwdabx3BFywkyezCzXr
	 /JL0i82OkKNMq+xv5pukyfRlDblhUcQehL9sHS+o/fyZeUN+8dSqfq/2fzNeH9S7kWubs
	 9BB0iyBK3Gj40bzaKtqHgbDxE7jfcRo4VgWti2yvKHO7X9otN8TrkAG7HlnTuzz493nM6
	 0mGWQcgpcioAuvLboaj3m4yCWAiwjLmOTamjvqNfHroF0YMC+K4oeylUMtIMl7C8BMtX8
	 p12u96IGTPnk8qxuyL8gtm2G/qi2IVloP1ZB6lSWNKzDAOD9YBV1fENt6Raa39sEIxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
	b=kM52I1zF2Z3oow+G0BDbnkmh33F0dfjuPCWEYMd+RaYrh02y7TPGgstM/cId8OtVIyYf
	 XRAlLEYgG0RSNynT+rkT2WezQqA5VxWMkJ4mazM19C/iaPenbgoEMQkRKYH3dHPL4cxhW
	 +4iU2QvNSbwcw0Gk8ulOWL0NvSINJc8gWLpkvXgnyfNhoJXgDdwRYqd9ItEI4xB4Svd1X
	 V354Yu+9ocMNubj+Ibl8+zOfrWvbU7RXEB3zO3af00sM5z8THIFmsDfUiuABWgbmWuCVG
	 ndAvKkiTQ7KGQGtSdjr+P2x4BIojmJRm/5DRUjY/KxltTsR4Fk9VV3P8qlEChnoSp1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aTDt9/PE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JldXiQNq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA31606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA31606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTDt9/PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JldXiQNq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9GK018889
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:15:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=; b=aTDt9/PEbA7goA89
	KGyrk6woyhLmPSW3yZvcXtnnd1xCaONSR1MSmh1CcUuwHlWR6c0eccl6EKdmcD+5
	yCUdUTmK2X4JWMcikdvDfFTdlh40qljZWs7Spoxzw19P7PsAhc1sQ3bJ/oEEwNXi
	OJONIDnBgS2NGT4jVqXXKhqZITZLmJuu8VjfxdyL3UQu7geRalDaEuHDPl5rQQf+
	NgNdFWZnRLud9mcATYsVeAPsfO0SMTpHWa07AVj7Kw9z1w5UsvUfR5kA4X0zcY0p
	uuW5LvrrvowmomapVp3r8pWBI/xz2/lnA2oW/O4ZEpd+US5LhZ5bF/lsRIHFrKnz
	RTFcjg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b0gw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:15:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so3116513685a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206559; cv=none;
        d=google.com; s=arc-20260327;
        b=Nt+0dSxpp7lHnMexBVQVBQjg/bYNZ9mwGYuH4pDxhaen8uSOumHJWcWuspSiZ5vHNN
         Dge3BXZdbDe3pOXCNMjrvXA7yR05u04GEh8wKy6w9Gqbm4AQlyKz5jkykgK14aXIpTla
         qcoMGUwchtu3U11tQeGloXp4Y696eEZhwf4l6NFJvxxr8OVPjQEIS8hkE0+pukPg4bJ5
         FYzgUcSTO1kkvXA8bc/HnAn2d4/pHiiRrryU5iY+fCC05Ea8vWwJXlSRnHXUuPWqpjYJ
         hDzE8+l6s3Z5GQCW73DzEi3dWWNAwnmBqip5GEAi/0f1aV+NBoX5Mm6lckE206QNlsc7
         nUHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        fh=apnhHMdlL6DK0QtqOqZCviimDZtVdxTDoTLe8oNtARM=;
        b=Jl58c5nQjgwvIxiHZ79MuvcHhg543rJXxWFw4y64uCeWhbif+pBNN2MpNISmh5pPmn
         DSB92dyH6J+eU8eORv6CvlH4o8G/OtpQJ/TMhQJ24nV8Kumm7dFop4f2vR8DWVeRZebZ
         0+kYFOThaBGwttEntzIKLx5+gdb49LDIY+q8zXlPslrk8+pHJDzmlX6UfziQCDEqqHZ9
         7WL1Bf4GpKh3X4nurBq0jjSsHmGQZjiQ91uDs+0ezldyJQCXlU9c/X3x0t1hgJUvkmx4
         xlRkvWq5l6FOje2HwF/UJE33hPoBNAeu62fPDxDIBweXlHtfYnInshoETGfpTuNqtgtS
         inNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206559; x=1796811359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=JldXiQNq6xM57EcUH5VWTO0n1YGRHYTwFHtXQTJQUGm1WNinXipfJqMJ3K8xnD7CNe
         WScVBHN5vwwwIXCn7G24ZolXSaA2/d/QBSywePRFfxYiT0VbsSSWY0XW8E15JBgndnDV
         g/Afs4m+YhHzPG2u1PQD+vzNDXpPiHH/rlk/bYK3P19G1s8keLivfmwVvBGbbmvjcHMH
         49h6zdCozJvGEILcyhoL+l+6zke599J4At3x+svd83HUmg4aDb1bPmOQ4oQosznPWjiZ
         CSR1mD13D6Gqwuh77Vu3LgLWfE3v5e04SBHSzDPLlNmlDcZsXHLHNBE3U5zqss92MM8k
         IuMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206559; x=1796811359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=ovHwnB6oqhuNUqAs7li8MPlYkIih99TELmoqZGrKaUfVjK7vS7QlsnkbWZ59s1eH6J
         3z5HgNpgVuLOv3Y8Zzj/9qJN65PfOUEMvApg8rGsAzRTFCpHTXNj77wDtO/cFcZ3/k9x
         SwhZl/hOxu7iaBGET7zVOAQFH7qETom4S8rIFgsxyfS/yPSzZ3I+r2MUv0+PFSSLoNM4
         V8xZagEPg46z0qmHH2VyALejDPwGXY5844dx3ENqWKuMjZ12h3jtYK83UjN7ki6h63BI
         ZpovTLS+OZGhf4dh9lb4jYMQpmhd39Cy+gDCsARTlEOyLPgFYrVg4t3Yj2j8iD6KJPF8
         YOkw==
X-Forwarded-Encrypted: i=1; AL+hErHBy32jluzrAEHPl0AMJkGzg6nFM5PmrZRrT58MLMI0Pamw9hs8p4gMF6ORHpLH+LoEGSU3qLav89gfBMMk@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fb7GR6QZluX7Iwe2pYVZ/Zc5VIYHNlp/lCLjohs1+T3vOwi8g
	uAMp1loaSfM3nWMCmFB0rdvPydlmJReYimJ3d7DU2eaz2XtnUcNq/oq/J9YJFWQ1dmfs6gHg9Gq
	B8kOg94tUkRxK4yvWPUxElfocrcQrUaUJn5FbJt3Rcj1o8UbfSuTueOCWxJK+UF+FYRyfdPl5Bx
	MLDVpsZT/GIEhGVPXqxQ9FPY79LsOO32UC86GqnGOgK5s=
X-Gm-Gg: AZFdTZf6k3T9dZdYDGiy9VXgMdzJaistSm89GxCF9pu9fZ59rTRhIkBR5w5ghTQyIJH
	s5ZkNiq5EY3LIOCR+yAbkuWqCq8cQCfgQ8IaplJbRQ4ga2qA6PM2SkfFttt9WwnPCPMdeZVy+Pu
	EZ/u0Mi06P0CW0LbtMv7gXK9fST2WbNfbIZQ1CqPZw8EW4yoPT+BEs0uDlOcSznKGKmHYx/MT6Z
	kzfVx8+jsPQNZnbvK2wGPljzHfeEEAJ/BcKF+IaKgAIIK9XjOZSMi8lVyp+mudkRf8PWpcBHkk=
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr7581146085a.57.1796206558897;
        Wed, 02 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id
 af79cd13be357-949bab0ee9bmr7581143285a.57.1796206558379; Wed, 02 Dec 2026
 02:15:58 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:15:47 +0100
X-Gm-Features: Aa3M54ow0lTccGXG3wcPxKQrQeKYPmodzDOZ6lDkH8bfuLAaEE95zmgdpXRuxfU
Message-ID: <CAFEp6-1xoB3j1QEXZJHe-1ektFxXdg=cr6=mwGbUuX0XB0dEvw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX92x5sea9x3pP
 G1XceDkFrRlFtvdUzVdtKWXqPvAmDYwqf5ulEXqeAItLb7yyqKhaBMH35TVFLa9YvKcBboZ71MT
 OYXupOUm8wKy9t1Zhebo1XZdHzPouL/UJnxI13Y52PcmsratAP2ZCfDfiydAGbEzGwIEWQW2pkV
 PDxMQ0glve25e1UHkXNjd3HV97G7IJwJlDILC/bKfRm0ZzF3DXYKXDn8YNe73dzn6EvZkkYYvpx
 LmC7ZmfWnifa5JG1QaGAT18gfdM+fFNmPf/XXgZnlLoRR95snXDSEoWmS20j1Y4KKLkA9zDGPBw
 CtC3EJR+kdxk/X4EI8DecqiYXtBfBTI22HVt/fa0uerFM7diFkOKVfy2HZSYKYsMYcgB1FocaBW
 FZigQlJfkEArO7TWPaaOo1gw5RG23o2o7u9wYbWUVnkZD3kU2OxZYsyLX52JSct2/VFPlLn7d7C
 VQY5SDxHkS/s5dcwg8A==
X-Proofpoint-GUID: nU02Si0yDtJWj-jo51cNBFqnaTHpq9X2
X-Proofpoint-ORIG-GUID: nU02Si0yDtJWj-jo51cNBFqnaTHpq9X2
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fefdf cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXyqIpaxHW606i
 KJ0RMaj478Ez1F/kXBQzEwmf31PEJOTUVqWSwrQf8nH8p44Zvj0xO4S7c1KvMkkjGMwTsNctP+i
 bdJ5c0YTiZhGwm35SO4NpeqU8hOI6a4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> Currently, mhi_pm_suspend() returns -EBUSY when suspend is not completed
> due to device asserting WAKE or packets pending to be transferred to the
> device. While this suspend abort works fine for runtime suspend, it is a
> disaster for system suspend, because a single driver aborting suspend
> aborts the entire suspend process.
>
> So to fix this issue, introduce a new API mhi_pm_suspend_force(), which
> forces the MHI stack to trigger suspend instead of bailing out. It does s=
o
> by waiting 100ms for the pending packets to be drained and ignoring devic=
e
> WAKE. Even if the device is wakeup capable, suspend can proceed and the
> device can wakeup the system later.

Why ignoring device wake? can we have more info on this.

>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org
> ---
>  drivers/bus/mhi/host/internal.h |  3 +++
>  drivers/bus/mhi/host/pm.c       | 38 ++++++++++++++++++++++++++++++++---=
---
>  include/linux/mhi.h             | 14 ++++++++++++++
>  3 files changed, 49 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/internal.h b/drivers/bus/mhi/host/inter=
nal.h
> index 7b0ee5e3a12d..a11a00b2eda5 100644
> --- a/drivers/bus/mhi/host/internal.h
> +++ b/drivers/bus/mhi/host/internal.h
> @@ -292,6 +292,9 @@ struct mhi_chan {
>  /* Default MHI timeout */
>  #define MHI_TIMEOUT_MS (1000)
>
> +#define MHI_PKT_DRAIN_POLL_US (1 * USEC_PER_MSEC)
> +#define MHI_PKT_DRAIN_TIMEOUT_US (100 * USEC_PER_MSEC)
> +
>  /* debugfs related functions */
>  #ifdef CONFIG_MHI_BUS_DEBUG
>  void mhi_create_debugfs(struct mhi_controller *mhi_cntrl);
> diff --git a/drivers/bus/mhi/host/pm.c b/drivers/bus/mhi/host/pm.c
> index ced83fbb1a51..847774f19161 100644
> --- a/drivers/bus/mhi/host/pm.c
> +++ b/drivers/bus/mhi/host/pm.c
> @@ -9,6 +9,7 @@
>  #include <linux/dma-direction.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/interrupt.h>
> +#include <linux/iopoll.h>
>  #include <linux/list.h>
>  #include <linux/mhi.h>
>  #include <linux/module.h>
> @@ -856,7 +857,7 @@ void mhi_pm_st_worker(struct work_struct *work)
>         }
>  }
>
> -int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +static int __mhi_pm_suspend(struct mhi_controller *mhi_cntrl, bool force=
)
>  {
>         struct mhi_chan *itr, *tmp;
>         struct device *dev =3D &mhi_cntrl->mhi_dev->dev;
> @@ -869,10 +870,24 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl=
)
>         if (MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state))
>                 return -EIO;
>
> -       /* Return busy if there are any pending resources */
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> -           atomic_read(&mhi_cntrl->pending_pkts))
> -               return -EBUSY;
> +       if (force) {
> +               int pkts;
> +
> +               ret =3D readx_poll_timeout(atomic_read, &mhi_cntrl->pendi=
ng_pkts, pkts,
> +                                        !pkts || MHI_PM_IN_ERROR_STATE(m=
hi_cntrl->pm_state),
> +                                        MHI_PKT_DRAIN_POLL_US, MHI_PKT_D=
RAIN_TIMEOUT_US);
> +
> +               if (ret || MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state)) {
> +                       dev_err(dev, "Could not drain pending packets, PM=
 state: %s\n",
> +                               to_mhi_pm_state_str(mhi_cntrl->pm_state))=
;
> +                       return -EIO;

That would probably deserve a dedicated flush/drain helper, but
otherwise looks good.

> +               }
> +       } else {
> +               /* Return busy if there are any pending resources */
> +               if (atomic_read(&mhi_cntrl->dev_wake) ||
> +                   atomic_read(&mhi_cntrl->pending_pkts))
> +                       return -EBUSY;
> +       }
>
>         /* Take MHI out of M2 state */
>         read_lock_bh(&mhi_cntrl->pm_lock);
> @@ -897,7 +912,7 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         write_lock_irq(&mhi_cntrl->pm_lock);
>
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> +       if ((!force && atomic_read(&mhi_cntrl->dev_wake)) ||
>             atomic_read(&mhi_cntrl->pending_pkts)) {
>                 write_unlock_irq(&mhi_cntrl->pm_lock);
>                 return -EBUSY;
> @@ -959,8 +974,19 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         return 0;
>  }
> +
> +int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, false);
> +}
>  EXPORT_SYMBOL_GPL(mhi_pm_suspend);
>
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, true);
> +}
> +EXPORT_SYMBOL_GPL(mhi_pm_suspend_force);
> +
>  static int __mhi_pm_resume(struct mhi_controller *mhi_cntrl, bool force)
>  {
>         struct mhi_chan *itr, *tmp;
> diff --git a/include/linux/mhi.h b/include/linux/mhi.h
> index 65e8a397cc50..63823214f3fb 100644
> --- a/include/linux/mhi.h
> +++ b/include/linux/mhi.h
> @@ -674,6 +674,20 @@ void mhi_unprepare_after_power_down(struct mhi_contr=
oller *mhi_cntrl);
>   */
>  int mhi_pm_suspend(struct mhi_controller *mhi_cntrl);
>
> +/**
> + * mhi_pm_suspend_force - Force MHI into a suspended state
> + * @mhi_cntrl: MHI controller
> + *
> + * Like mhi_pm_suspend(), but instead of returning busy as soon as the d=
evice
> + * has pending work, it waits a bounded time for the uplink transfers to=
 drain
> + * and ignores the device WAKE vote. A wakeup capable device can still w=
ake the
> + * system up later. This API is intended for system suspend, where one d=
river
> + * refusing to suspend aborts the whole transition.
> + *
> + * Return: 0 if the suspend succeeds, a negative error code otherwise
> + */
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl);
> +
>  /**
>   * mhi_pm_resume - Resume MHI from suspended state
>   * @mhi_cntrl: MHI controller
>
> --
> 2.43.0
>
>
