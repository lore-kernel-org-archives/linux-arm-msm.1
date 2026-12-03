Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=VIz1nN8vrMKFU0beRrLfU4ACIeQ/LC8XYoJ0FgDmlaJMcv2EpX3L0zc6N7qiZqUBSpVX
	 9ZfhhiUa1/PMDWzBFRxilbOBNRrrhp3a9R9no4IsY0AWjO6DURffIS84SAy1q9Jsp0MiW
	 tfsogc6TAak9iw8lv5guA1jexSoHvNDEzNwJj9OJaPQk6q+bzXDqq1p0f2RSJo79EzAVO
	 9Mxze+DkyYSFTA4Q0AF0VzoBzVrBWAk49ZFmUM9vx+oHALZUYzkaU+kz6nu2H3s7JQr9T
	 Xrveot9XZO97Awl+c0Su1o+3HFRf5pQMA/9vNsXWCmzqVIvYVWBxszRZXS90Njqd2Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=xDs6QuiJesCMP7alQkZnA6YauVO+X9LRzrxBculo9Pj5Xxelr5JZxtsMfAuy1Y9YTSna
	 LKdqHcTqrH0jRb0kSGp9e6G8R2sPVypRqTkctsiAts75KbKA1d4OaGgt8ckGkb4/x7RR/
	 ILIvjrmMXgWhNgjXhm+8iqmm75mJN9bJ++n5yrTg4F1laM5rUieDOhfmRftaHAMxUErQ/
	 sxMjFwFXytEUkVph1yZCLJkvIStXCrInbo1xT66YikJrULIACOt1fnvb5za9UcZlbaTxV
	 OodtC38GzMU0AA7IHf18BcgBtLkg0/0cTN9WdxVNospK/ivH9KfSYOmV4BJKfa/yz1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A88F606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A88F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B354V4G2611449
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78cvq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b502255651so222367767b3.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=Xe7k1hc8ZpI/7Z8rPTdL+3Rw4kdepWv4TWrvaN4m6KIdRxy4VrzFn90r5lpwb3y5IJ
         rWlzXB6zcO2NPdxaJwHBD3SX74h5we2DmGtMO/+kSxUo8KhmE5pEDY7mgqIA+wSb3SID
         4956a6jYqHPwvXX6wB8+igmTjM/c5z55IlU3BbKe9AOD38DMAhcq4/HuLfbD81KlIzle
         n/T2mlt5WNbGJToym0soDU1u/YWuDOhwzbLr1HE1heBqrtasCQHad58lj6LolTaRr+Ig
         fyOa3E9jTA368r/gMyjN+ZMtMOWrnAMAduLHnkd717jTRgIMn8sL3G71eKFwzue9Tmhj
         xoIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=zMlAs0IpbYc7SkRlJwWmt69KXWNuP2DdgzkW8fVr9XA=;
        b=IF7NHC2wkeuCMj5ORAkJK9okjLlMXnVCUx+hTY0HFZH3ohFKzWWj63bQxauX19d8TO
         OB7ngALap+AHW6DcRw+46tYw0gTQEwMikWJUKac/+vNNcyKANdUIx5gfJBgMhW1qp7lw
         Cba3iJPOWMxvyvTNUL5aj5mMFUvdUc6mK43/zdtimyQE06fFgKUQK8G4yG0LWsKaOxKf
         RC6ZhRyVFSOYL9KjQ3ZUMuFNEwhK/djM8hqA3yXxHWJ/mzzA6SOUdcDocVhQ9MKG9b2R
         t08QaQjMzK0Ooeqv8ini4zfDKZ/jwPZ8ZbvuKaMWerrBUP14ciAd8DWdEImMb/iDW620
         uH5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=ill26zyNqNic8ffokzP/nx7xDE9x3STIgj1dUFJMmRy+V5UFEAOT4bSsejx8r0NF2V
         3H7vtMi9fTeu0Nqg/pVdI7rbKS7zhnbyBl/BKw6iCDECys9VOpJpT4GyIldy9AEMEwp2
         APyrLT5Ud/WKFS/ODWj0w3R7luBYCMeK+PutJFF3F3x7lV28w/KvJT+WhsAGjePrzuvZ
         kWmLui1BoVXTyadusYNsH15/3AOC+jydUkBCnesZ1cCPXblxlishSUN1D/v8O1Mufrve
         vcAmvnPKxSWtTmjCjrtp0BfmeTYrVcs8K+bBFErrgQD2JoRLsLLK0XH+2pODyhKHzi/H
         +flw==
X-Forwarded-Encrypted: i=1; AL+hErFlXpaaEfELREC4mBp1GaoQA/w4uwbnd3WPzSn+3h5gBTZRra16NiKp+Fre0Fr161av71SbLeDNaMN7OOJC@vger.kernel.org
X-Gm-Message-State: APuU4Z9QhgBFXZmZbcrEI/MUkKEcuWiH+ynhF16O7FiHKILq8TFBLvO4
	8F1v4YbCgTfa+fG33D6HaTAfByBJjzE3/qJ7W8g2fEdqdF2c/nyamosx1c1OQ0OIKVRv1b1AcTG
	TBkqDuS9WWjSb4Z4hmI3ecBUZWYoSjuo+yR18a1cIPctDRwgSDyHrCPiUWp8uYpyT8FF1Ldy5rf
	5aQksdhg2+GrfnFBY+EtXd7+wjJMH1VXuktMsiVcw7WNM=
X-Gm-Gg: AZFdTZdeA++23OYpdGtquwMJdgbY2/1tMO8nzmnLlD6UKjpEOXR5YqG5b6TCPKvDlVq
	W10pWOS6IXeP3qK9ZjuQ+hnWub5K8xre4S6xiv4GNj/gC8BO7I+FuTc5WVhx+Sm+U5+Wa/PxBZd
	Ti0q38aWBgzYC/pAYhFLMHpySTnAuK35xNjY52h90XlfQ8nGNnvP+D2rJwDw==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062426d50.156.1796280266866;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX99rh1HnMp7aq
 YJmv/O/d0soEx0qWqV24oLBu6ekhSbhDMNc6nvSm0YgO9uMBU/D7DJU0q/QEaVg+HZZt5xWPi3z
 cij7lalDyjvCBakNxRjfzNq7Lo6jdXC+hpumVxAdyEmj6gzOOTVmbQPXY40raLs6ks8oiEGNVmo
 bjTGEb2rnb/ecLA8EMHCheXms5frcfSf6qp5/an29ujjyP7TWxCzcVWvhFjWCJS/JRW973iKcCp
 dAxqe5LW0Ip3mQLRhV0jDzOHYaHIXlX/YcMtJdzhs5Wd5nI5VEb6FmKfhSYfSCESZsUU6L4EvqG
 09R+XvpzNuNKRvHhwPIhtfhjci6hLUn5VHP/hlemywGteI8QOH9lHgxNCY86+9eKFO2gEiBYsDp
 6Y+A0W0KhjEbHxrdYeoOAakfLyooQRnSNkdhXYT6NyLImGNXUj2nyyoOqcIrT5aQ08sMbNNi4bT
 WKIpQgeEUwLE6229QlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXx9EJ07dracES
 KazjSkAlIHWeWZytmeHdG8yNVtk41MzSmtXfcQTEY1EQ+bBYlhI796IUXbX1Yne0M/fPJfd6Uc1
 K4Tt3ibqpi7DGzJCJfm16kQQDVTE4B0=
X-Proofpoint-ORIG-GUID: -C2LYAlKnCPqJj83WGDEhQxSNNq49F_1
X-Proofpoint-GUID: -C2LYAlKnCPqJj83WGDEhQxSNNq49F_1
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
