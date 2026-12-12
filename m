Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117518;
	b=yf6tDZL7bW+x7oyRKiyHBoHX+Zn7/aB1jULVqnvlXWwCcm34NDVA5+0kBH+Y7CQ6Ogjt
	 eqHG4DhZMZAJ1EI4MWNqaDO2npKAh0DYwfM3eHTsPBp0ByQBf8Pf8QfZObbHSc9xyivfW
	 ZLZ0Ve/tjRzhdtPwazOEF9uxwbQavjC1dYJg3qdPu+MOPl82S/yK4VLqhdDkrvAfm1DlF
	 AHoj26KKk4gF771ZShA/Uz6wHrPrInhSXspDsPEd+oNTuAMF/qLKVgT+Yd6kQOaFUQ7MR
	 Xgj/XQgFtQhWxpGn6lfVIUz75Uiu8hGzITIwL7qAP5b5nsn+/P2EO39PR6pQRbsYZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
	b=t+6+zG6P2+X51QlTluUumXF/hucVeWxkGSO9ng/fHMmJ4jsaoU7oTFEyuF4rSc6cmc2k
	 YiKZiYr6JK6XZeeYJOM7jN2usSfkmbuYCxBami8LJFP2kudlOB200NBHByOiRQ/qhFnDz
	 dIx3l0DXk7gdpqCWpDw3qcOwckpaaltV659vNHeyE/pqjo3h84dfCNt56nga7TtfKKHio
	 NaYGIcFm7t87nNvjgE/PnUtLnKKQW1GPhdGIj4jhrbD5pdjlobXhGeznnvWHQ80ZeHD9e
	 sj/YNSH4BQ38zNWYLOGDoyCq5jQt+lecK9wUVvT5ErFPUw33p1OMNKIJykp4Ib5WXzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZmS2C/w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e9g1J2s/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219BB606A32E
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219BB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZmS2C/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9g1J2s/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIac4h1647280
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=; b=VZmS2C/wBBsMEdo1
	LCU9N6xwn4v/EmvvIDpq32c6Ai8jFuzF8sAJLmrdB8rK03Oli6+heMcgOimCMk2Y
	qP8ofHQIfVB8l6hBkN4w/OLZoQdySAnehahAWNiLAb0OjS3c1wTBop/LsWrcmuD8
	0ignPCIexK8XRG2ZTWwuf4nHCNLKiBWrCFGNw7zhGp4tK2X1w12ff49fIBmDqmNg
	2XE/Mm5RQRttd8pOXPry8esFZGPdELZonVfyfqGZVNva8GMPm7MdCNABfWeD74D7
	qp3Zl9j2COCorteH2cbLZoXB6sUolQlk+LQhjKBvwfTJvFiMo172OKcIT//V79tv
	OKm/hw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61kq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso26664021cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117516; x=1797722316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
        b=e9g1J2s/VibR5GhffxEZch4wa6Mw9bidPyTDk30ipNm5mdF8tC+oEv3ntBiWRW7UDU
         VIoUkYTeMmuM+s4NmzcZsrvqqdrEumtnjJzty0qXvZFk+/oqzw+1sahkOnv3JyMZbRHQ
         scOuYTQnsDG+LLNg5M6YfDNLCcyEOrnonC9qrvWFM7mlia2kUuLA3OEK0sTpId+75xHV
         s2mDf0qWG2q7+g+Ozhr6UcD1MSZUnv04sASfyhACE5hocYDGn4Jfw6X8u5ZhsA8PTw+U
         2jwV43zrP5aiCXOC40Up961Hbwue6efJj1JPoJRMw/WlHfOWgUYE0NNzVp2/zS7n4crt
         kTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117516; x=1797722316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
        b=0w0I0cuZfaQNgj44ZipnLjYRJVDl7+KYkNIC5QaNlGiHz9XWctYm0ymU3JfLsmxIT5
         zV9BTtTFPHeI5KCGoIMNBUt7LdExdX4YoeO2frswNAb7KS8ywhJJPW/6I4beF2eTUJnR
         MG5CB2onvpKyyVDgeh+emIZKfOzWv7eKBHIuXF4gRoLdv13PLzl6UxLiR6vBxxza/9sb
         welPOVoHeWBAc226540MQhGWmGWlE3htBVV38OzDUsj1XCvje5MR3eIkDHYdTKATdh0f
         T4vPuRKR54htYK3ZrZ/Hsvgkd517qNvbwhDMgtj3lHhgFRh5R+moOOtSYVHcWTEQ794Z
         6TWg==
X-Gm-Message-State: APuU4Z+gSeMvPb64JEdgDYWrp10rtLSiE1ISrgLyuD3vTWKD32YBoLIO
	BU/1gfZq2C+0wUbYrHj608hyGRsvKhqq4+ZFT61fnqhfPZBlaBV7VSgOLXVBe3cT8H2LbOY2E9r
	CIJIl4/nwXxHE0F9kU3gIUpiUuqEtMXPCo+SZTyonLP4vSuwAqNTJRxiAUfG4T235H+rq
X-Gm-Gg: AZFdTZegdElI9QfC3jQBinQ+gJ/fmXfMOuknW8GoWe2h6XIpUp45W+TvBYbZ/JW6dE2
	4PxdERF79qaXc7BhisC63ZFNity/08gk5K0Ux9ZeObsf0IN0Tqx6hx2syuLRqlXPl/dKNMDtN9e
	txDuZaVozbLkC+oSIxJWS74GXW1+ImcoB2fpSTN6oVOLqyCwzFBWX3GbwLBWigEuBcNL+2lWap9
	GHK/gJtzv1j1AnRAJEFZMHoDhA+SP3cwyVEBYilgE+BGm90O8RZnSmfEvV+CjeSaM8BkmdzaXiW
	/ZrtpUKqQpvqLBzKx9wsxpPHx7sdzJkMbpBNiHUNC3qQFM/CuYvo3c2O0mjUkw1zozjf52D2qLs
	mlDnoIM69YXuUdCG0MEQYvwNoz3YRVfddZbIc+hJRSJkyK0sPos3/57C8CWlD+pK0Wl2vEsqX05
	bpMRlYv5Y3vR4iRC/NElksE6kIxA4UMX5amjKBPqSnr/JLsBxNTxbt/hoNixU8fw==
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id d75a77b69052e-55eab4d9e20mr43504611cf.5.1797117516371;
        Sat, 12 Dec 2026 15:18:36 -0800 (PST)
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id d75a77b69052e-55eab4d9e20mr43504381cf.5.1797117515913;
        Sat, 12 Dec 2026 15:18:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v9 00/29] drm/msm/dp: Add MST support for MSM chipsets
Date: Sun, 13 Dec 2026 01:17:48 +0200
Message-ID: <179711279303.3092400.332896956024885385.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2lKOp8yNMFGr
 7uUy5HKufQTXkQ2O5bS6NJ7Y4PLVIRsJpQgxMXgdUyKlr9X+FX4dIo8eXVOyeCzo1gRHzmPfBID
 54Fsh/RgCtbT4CTfmbns2E0/Y+NNHMO0QjremEhPTIk+qaBb4+M+w4g4Kj2zgFcE0pYyTjoGiOX
 lg1uyqvZ7ujENNLzwD7XEYtmkyC+Pui8C75PSmbgdMquyKVowbJq9HTRVAzOH0NrjJpQ653/UGK
 lMnJ40hAur8enaLmZPEpcpgoHKa0bBXSkWIgg6EQTdLyo86gPY10puK9pkWoLz9tbb9zny2P6jr
 mQpAghVIxAAGkcT3IJgaeIlW8Nn8LpFjj8XsS0iz8w0RZz6inrqqP/QDhrIUuw2TNmSHGOk6csQ
 ch2Otv2fpC3AP/oN+q+GoPZeemMSKjZsXZELIWuiUYTZQL9ua4bIVfaJAnh1Tx40E2NX+jKzH1+
 czrC/E8Wo4qKGM+jpVA==
X-Proofpoint-GUID: 5_npLsyENDtg0cKcQKYrlm00-ILBveaR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0Gcp427s8du6
 n7jzrCFxC4MylmCWyupLFi9UDXTS+By6Qr7HJlnddeA03AWHqOYdpOoF9VYrj9rtgRUrMw1xdkA
 OYGhiESvGQkcEap83SI7qhBJAV9WWjI=
X-Proofpoint-ORIG-GUID: 5_npLsyENDtg0cKcQKYrlm00-ILBveaR
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dd64c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=e5mUnYsNAAAA:8
 a=NtFGmenAaefONujONKUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092

On Thu, 19 Nov 2026 16:24:02 +0800, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> [...]

Applied to msm-next, thanks!

[01/29] drm/msm/dp: skip sink requests while the mainlink clocks are off
        https://gitlab.freedesktop.org/lumag/msm/-/commit/316f1496d730
[02/29] drm/msm/dp: add support to send ACT packets for MST
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5184a90f5e66
[03/29] drm/msm/dp: add support to enable MST in mainlink control
        https://gitlab.freedesktop.org/lumag/msm/-/commit/53836bbfe77a
[04/29] drm/msm/dp: no need to update tu calculation for mst
        https://gitlab.freedesktop.org/lumag/msm/-/commit/bcc173bf2243
[05/29] drm/msm/dp: always program MST_FIFO_CONSTANT_FILL for MST use cases
        https://gitlab.freedesktop.org/lumag/msm/-/commit/978f164fef69
[06/29] drm/msm/dp: add support for sending VCPF packets in DP controller
        https://gitlab.freedesktop.org/lumag/msm/-/commit/3040f32d9188
[07/29] drm/msm/dp: add support for MST channel slot allocation
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6250e7c57ff8
[08/29] drm/msm/dp: replace power_on with active_stream_mask
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5fed2bc9bdb0
[09/29] drm/msm/dp: factor out _helper variants of bridge ops accepting a panel
        https://gitlab.freedesktop.org/lumag/msm/-/commit/e2c94867ec26
[10/29] drm/msm/dp: add link_ready to manage link-level operations
        https://gitlab.freedesktop.org/lumag/msm/-/commit/15d4c3aac359

Best regards,
-- 
With best wishes
Dmitry


