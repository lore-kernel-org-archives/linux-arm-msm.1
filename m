Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219460;
	b=O2w2RkWHLmFXc+E5Pb8OOepN5puh7HF0ET6y9/xGBPNWawXz7VUlVq0iQc/YSeMMHb7R
	 YFLiygWJ2RZg4AefKmMj5e6zY8YmWM71i11ZWrpngBXYDxkjjpfqDynhjYK3OFHRUh8lX
	 zhNdP4RqdmDsMgO4Hy/8pfIIU63T3fqcktEw0QeYyR172UHbDhf103zQ9sgZ4L1g8t2EC
	 V5JBD+F9faAVW4yUCLIc9nBwuTnc5JDMyTXi9EMQLymq9ZRNMyxrmmJsFZbDQz61YdlIp
	 IikoEX819JBTNC80uPbOVjxLmWBJBdvG/ZioMPkkIZmgsTCeaf/T9apGn6OE0Alaepg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
	b=a7yy/sFYZ6438DhFN1loy/CSvmGM1n5Oq5SSh0wr1y4cQXYBNFKVjvA9ZlJORDo9nHkS
	 qHGqx4U7PmSsRkdALY6hN7xeDyfN39lsFR0UQdJkdRuTJK358wdkTBB80JGSAIUnjt7hX
	 icQQXymZS3qSkNaapcPkawGdagcrTNeer+GYj9phOQjKgUgDF+TwVgYg2/QG8vLi8wRAU
	 HX2XbPFGAtB9bqLMwiYDjdjZv7UnUMDpllXKWbiYLcqZVuUI3Cp9F9EhX06PLv18eE972
	 Gbxd7oEn/w4+NJU2uyPXWI+hwcA5Kg+yLn+lJU40xMwmaHpu2Sx684f6Z5LkPyyIuLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dksQpIR9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgHkBmB8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAB5606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 13:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAB5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dksQpIR9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgHkBmB8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B2mZ1848815
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 13:50:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=; b=dksQpIR9eL+mOrEa
	tWQ3yS99FVVrjz2omdc+OhA648D1AxlmFAjPswPVhyTQ+HFo4Minl7+cpVbXslSb
	M47Pg/sLz7PnEo/vmlCIdDAgOgz2FVUCd5oRw2N5JCs1IT/3WAnWO7Sa8+aVrNAW
	xTF95HEe16EJFMZCYtP/4Kc+IS3ixO/XcDhP74ejs50zvY6qGWdamQ0othdrbech
	/tlrZ96FGlrKpNoK0QfsxOEjjkCo+oCiPkzBGMVcFbWIB6+vyDFxRkoQROQ/Nqij
	VGZXfiDWDoLmCc5qRoHw7ZRCOfgCIPxb5DRb+X68bqhs4XQTX4IUhuweWcgX6azU
	2A9x+A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430jt5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 13:50:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f6f4fe531so2007695685a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 05:50:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219458; cv=none;
        d=google.com; s=arc-20260327;
        b=SJwrDSNEyhS2NsBYl19t2W3trwctMpuKMtp6RMG+5aHPoj9TOh6rV0JVoFL6y+Hi1u
         LEZpLlZDcbOyBZ9sF7E/FwqGhocuRjWehHcAUFv3U8lNfUI9wUTO9FilWzRd8aOgGEmt
         NRY0YYR4zLiewJ5oyQxtg2SwspCE8moyevo1mVkNKSSI7I18qeWQGuVJpL94UQQoYwET
         pvyYG82MOamB2BC5y4Lnc/KTI3mKcxgAbUuJWM93O+u4CNt+RZp1V0DDiTMOhARoq7sV
         Nz+krQvaMFulEW5FfN8CFzOemgQf7f+WlXKXV0KIkwYHnGpsORv9bdhWmatu4PefaH37
         eu9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        fh=bmfFUyhY5N5kUWEW9iLp8uIdxjrAer66VEzwDBCRfAM=;
        b=dDsfqs/PqMPfsD9d7EyU44bLom45tHNz0TQJHZLVxzL+e1eAM1foSFftyZhokv8AtS
         P48o1L+qW9v3XtHgxkbYNiIC2kmNUxGXvLQ1XnTcFc1PfWsWmlxKdVQBdwyqJDihmO+m
         Odjdm9/D/gfprpTVzpWOA1J8Xr8ot8nbycFJ3EZjzO4fxKqUed0B2WQfL/H6/ALXNRDC
         V7DoHOyajme6hjdEo4gXLHb+xAliM9Gq17dQ4rt+3ApH92kegsfAluhAtmvLcp6ABi9g
         apAi7m/ugKLhh4goACvqcBXlvcDIOFj2dPVkTSfYsQKins+gLUIns0CehLtiWH5MWLjb
         jrVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219458; x=1796824258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        b=AgHkBmB8rkv8g+078nVLMh4vEagNThoUO2WT+uOEaE/K4BcPiDLW/FbgZbjyxVQOoz
         BsCRZJMeVxL+7G2iCYmn4gF8fOa8S8NlMIV3z1NLd+6iCETD1o0FDlWYPOrQuyHL4jq2
         YqT2RBueCdEQqQt+4XwpWB4IE6peZL/XKYrSAEUCOrblCV/dQVVI7jZuasMacCQ+k8qM
         W792c3vU8F4bCORcyaCG3K1Q5JTsC6o30MhWxCvgC7JTgj2Q9qt4xNLF7S/sdvDA2P6l
         WsixdaNS09zR8rsTbQOreyHlF1V9m58NtJIOy4VrJ5PzSisD9TOa5mw2JzYlxWQ1Pbxl
         MAgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219458; x=1796824258;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        b=mUlwo5i9Nnatag/XfMDAuOobgIsphAm8XqvbFu0j3I3NMlsjlAqTCSLMazU+Tx1P+r
         AhkaDaj3ge2Z9J4rTCBQFjnSqE0oQsNUdmZi8AFK8VWBkpPeOcij7sCw9pWA2NKi5of2
         h381MgGtMCVEKFdlMJGcFB97CK+K55yvLS+7o/w1g48tcW6w2xRw/FvQDf3qFipDAwwU
         eOvHCe9DEd3o7wKeV2hiw2neM+0ScmXsh9sXSpve/+ZgCvd/aF9Xd6oE4ivmje2X5RaN
         Sv+MzcrL0cfbP43Zve+gycoBnocMqoGIaM5vMMN3gvkfw0Ox69TGuLUlnzV3mXkLbtB8
         32Xg==
X-Forwarded-Encrypted: i=1; AL+hErF6Fjkd4hn4nZwXjRItMGQ/oI0AekZfVMsP0EMy/SUUUuUxudWv9DlFzBtAC+iH3ZNMZk5q7EsslnqUiHUC@vger.kernel.org
X-Gm-Message-State: APuU4Z+y0Vncj9Tf24EV/DL8UYysOe1V7w0f2RTqfvrqXmU7ElNBpR0e
	n+D2W9yEBo/rGvfqcmyipBWmFnSvk06YF/NWa3Leixc22Zcl4CEV1lmD8IhEPzludEspDS0mJW8
	LAdsJZkw4UoBHG950/NCJhx9DmKs9A5vEBgGUw8vafUWZHUmzVkr0we/ummjclYZIFnL0bYjDF+
	Xc0YF6IZzClmWPnmxK4jWsQhY5PWyO/dZppZwReme1Os8=
X-Gm-Gg: AZFdTZfVj6P8Z7O1HjgCrkaJ2h3TdpDn3oafq3UpKs0K2COuJfLWxAfZO2hWQGJlxgH
	ztN1uyjGt8aInmg78mVJ9jAKoodKPFRxw2/xf/Lp6eLq+0GDVQrELKSboz6mCc9Aj9uWAOKDytZ
	274KzLwGUOD+K7da48cVrU2Lj/OS1ka1ToFPkJfk3yGQ8gI7VFim+hdur+h8edNZjaF6HO1ehFD
	ajpEqzgtfnVIZT2bJQVY/+o1oSzXPdtdS0ar6nivAm6npQQ1GUaqDv5HaJQ/NH1cTTz5h2+kSM=
X-Received: by 2002:a05:620a:4713:b0:949:8bd3:544d with SMTP id af79cd13be357-949ba9e9881mr7497191285a.58.1796219458176;
        Wed, 02 Dec 2026 05:50:58 -0800 (PST)
X-Received: by 2002:a05:620a:4713:b0:949:8bd3:544d with SMTP id
 af79cd13be357-949ba9e9881mr7497186085a.58.1796219457685; Wed, 02 Dec 2026
 05:50:57 -0800 (PST)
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
Date: Wed, 2 Dec 2026 14:50:46 +0100
X-Gm-Features: Aa3M54pWkLiAFlk4eauAayD8FZyHfLCEnRkFxqTonCYEYeu-Oj9d-R_ZZ4CInHc
Message-ID: <CAFEp6-3JK6rpw=shvWNp-OaOuyzG+=XkvnYZu7Ur6mrC7B8uuw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfXxJVnEDI8Yo2o
 hX6Gz1qYVl1AQyDnuYiNcfoZS+MD8j5L5nz6ums/CMgIlT0N+ZBtTZ2bFtoqhGgo4eecvKg52jP
 xulEtuOIchLOqEYpZsKWh2CqFU43h8GL0HDMKVvZ07ypdBtKZ2HvZmd0KlA1k3Vmf9GM/Zt991w
 ZBjUigwX/noWYpLoeI3uqIizFIY6v7cMs40a6OTBcxuJB0zHe5l/127MigeS8DobmHmwH1TGpPF
 AhkfqiQWXF7CaYyO513AIzPIAqOFJzyOnfcx0jzsggsb7qFRXBKnu99HddI5C/g0F6f5ldT4Out
 IBm/nq2ViINqqURWE36ak09m9Id9v9h/ZrVrBeSAKdCf/Kv0eSRzRWcVsUuUK0rjyoVf2TxpLv3
 BW/XsHarq4Z+uRMA6JTjEbFtmqbquiUowyc6oR4wzxKMqd7oPvk1zQb9jEp3KOFgOY1HQSHQ0zl
 l61TXRkA698nTzjyhyw==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b102243 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfX/6dItBc9XA/X
 aFYRbd6uhHkF8Bn8h9+ByzWw98oFE/SQemcDrhDnq3z0MVMuQMxnWE0mlFUeMKf2L6liXyyOHi7
 t8fKG/vHzHjXqwxxbP+rUDWwtHRf2NI=
X-Proofpoint-GUID: bpJVcZI14c2AgExFdDSGoNxEQbX4FC-x
X-Proofpoint-ORIG-GUID: bpJVcZI14c2AgExFdDSGoNxEQbX4FC-x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020055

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
>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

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
