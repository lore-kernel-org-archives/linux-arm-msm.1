Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836902;
	b=4pULUmjG1Bm8N9OXxtewNV7izYSnOcn7jsCYN1NAJslHbmebr2KDdWypEE1PYd+rvAg+
	 gYkFhTrNQv4O8vGgnOa8Q9Vmamqr8/5fG3DzLqECT2IwKejxYawC9Bd1egNezn6W4bhQe
	 fqZc7RdLGGrWWuZrNg1gAvvnMhgmBfHeuFQusm8Sxw/3chJ19JtoVwu4yYxvOzBxDsBbN
	 MztvjYLcoyMODDqq0gAxDKN4A7YIAjByp7tSqwAk69gqsdJWtiTVKJTqmcFjpGgzBAepT
	 uxH8Z/nEs3jnQcJgzx9JZPcXgvfxXKE7rJ+pfRXoXcsP7Z2EAPxzm/VAPLKpK8DliPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
	b=nQK1n/CCXvMRfoRFZevmaHyyJlnzPOyFDnDbktWT67h+5k1zrsw3nlfu1PKroc1KrctE
	 lCJmLmmjPe7sSHvLyhh+KbbUKVXK+eizJ2oIh/YHQ2x7RPv4PHl3dUwQdEvMU6+BmNpDg
	 IYpeRXBhAV1+SITRcg6QAtcswelrbZJ099lrkGb+HVp9aXZschBFlUyVL3N2o/WbMNYCf
	 aeFxD71SiH/zb/VkEo1RdqUuyyXatZPXX9xjh3EOhsonCJQppaEWuK6Mh/jDXI8iYgOft
	 4rf1m0n+Soe+kRa1F1GbP1XnszklBr/FI18MGtRxhFMN011MSbCGnqVl50So8fHaYqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loilYiq6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoMTJso6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A524606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A524606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loilYiq6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UoMTJso6
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agS62525054
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1nqVOWrsouT5Kmbu8JYHjUGG
	A01XzfT+CueF5glbNYc=; b=loilYiq6KxEDG1oIlSfqr7e9zyhLYhguy7FUdSyi
	0ol33ffoqwCVImKdHK9ULAZ2MpZ9Pjx+AwcNkkJJHq2INMXvDPHr/N2QGskuQ3Q3
	tV03VmlBafa9ZDepk7pVEqq1uFzm0tLl9PxWdAt+Gkcrg44CLPV5ee6Kp0KQjKua
	gyJNQpEGEsCicWCxHG/iXVcarrh/+RJbTjE2A1rXVRrI4iafJz9jFlenDabpP1oj
	syLJuyxRDPgl1f6gq9b0g7WAaQmmnuEnbZisoLcDg29On7awzcm7UVokJhWtdILS
	kb7IoxQYyIYFxwX9Joao53n9K858aNatJgSeHfcGeUEw+A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hw55x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:08:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so2955377a91.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 23:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797836900; x=1798441700; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
        b=UoMTJso6xVOOomP5q08sXmZWIbCrdjF3LSjC7+04ixXAFX4wbIZsFcTArwLYxxuZrq
         dRxNRTrdZr5afs5bhtPBRQ4ehxg1Ombcmn+HUuqclmmBe3j9rDFIKTKvaGn6xqXVhqH0
         JRKjh4jaP2+AaVFaMNSTuABYVciDbkEsJglb/UEzKZNpvCpyYsKueJ/0Nq406c6vGLEi
         D3mOPzXZhjBhWjyB3skKcRCo/IhxPoKy8yoWA3GOmQzefLDDkm4Bd1atSrUF3Wvfk16u
         sAJeEGQFt81SvehStfGqeMO7YzYEYoraxgWB1w0sHHkeuAg8pxj7H+F4ah8gLAuYrtRL
         Wjvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836900; x=1798441700;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1nqVOWrsouT5Kmbu8JYHjUGGA01XzfT+CueF5glbNYc=;
        b=Muak3Y6ClzeW+gDRxffU0OyN3KG0NadB4ZU63b5vQC/Xd6HZ55BG5/eOdQU4wbjkv1
         9WzdGYw+jAmwSbUhhpfS3YNSDsthpnM/xi3NR7PnCwjNLDshOQJkqLTJtx/rF3f+icU7
         dm7tOeWvL79fyVZTJjN3q0JUvW+U5PGkD68ogXy+Ml0nxgQt5p36QthADIf3fZjOhY1i
         K3fKTMFthba+LECsj5d+xQFYDH0NIAl5GaHnsTFGZ4gjHfrD3jjKVkmIo99RaY2YB4sV
         aun/NQIoLOr1CjOAsWTgzr16o7AB4xqhm6RJlgaFXcs/OWZ8B2PGL7WSUAKo8F/zpRtK
         OBaQ==
X-Forwarded-Encrypted: i=1; AL+hErFnyfmdU9i8R+c2iTrFDf2l5UitvmFHpyWrxMyd0NZx5QHKabc05E5w6kQPyoaGswCq0JkkEMBFV93d5Avv@vger.kernel.org
X-Gm-Message-State: AB4q+uFsXjx/QOEERlMQMjkPQ5NclUn5IMqw8JNEs3udOPiPAESs2TBe
	UwWIN/VWoVE1whKPoxyd7yvvR0EccmTxhZGmmnjtxd/iWvkDE2uCNozdkCNNmMON2gyrMvS9u5i
	hCozh/TatZHivNs2N7tVZpaLzcHPlCcw/B/+BXPIM/rxXmtddnC3rIpjSKYqK3nxsRw4+
X-Gm-Gg: AZFdTZcXyR3+i7QFGL9PHCmRof5Mw+wEvI/6kkx4xgijb/DnJN21O048k3Ln+6ZpZjh
	IEsNx/L2fqmSxnET2w5sivU1rGkxvXQifKDNx5JPZB7dkX0r+kKB1j/+rMgIvJ1mK+iBru6+vPS
	/JL9UMs7k7PuhLRc8CWjhlu/s0ehoQw3QyIxwuNhpm3wROwXLOk4/mNUPPy6IybQZ35WHCzHIWW
	LAti9YcOdnRzHQaWhpviEvlG9rdpsmbFV7q4rMNK3fURqLtj4XjXjP/yIqWEBkNap2cLTe1qiKU
	Wb0jjIugNf2RE7MqHlyEu9Fj4O9muyuaBaSHI/S0pNBcoorxg4H2NlqnEyZQOvk0GEy4bTCXxGB
	8nm3EEgYh4r6hY/TM7NjVW+diM9zj0CR1i12dZeoAZCbtGaMTSVRYOLj1KLZl1KXjY5Mw4eLL2I
	n61ewTzXJVoLHxFkyB6gm6JF0SnA==
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr4322873a91.60.1797836899994;
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
X-Received: by 2002:a17:90b:53cb:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3b9b6a7627bmr4322852a91.60.1797836899517;
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm4591101b3a.29.2026.12.20.23.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:08:19 -0800 (PST)
Date: Mon, 21 Dec 2026 15:08:13 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Message-ID: <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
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
In-Reply-To: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Proofpoint-GUID: HuLIko2WNcYUdxrlmjchQKUEPt8405xo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXxFJws69zs1Ej
 V45OgyDC1X7jIlIJgAnZ1YE4IFsPukgNvVm+1g9fwinlx1/eP7r0ETmd9yTP8JQ6HueoSxGEaG/
 +IkcitA3S5cxPHSA36roSED0x7TJOm8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXxW2MI9nu7Yx5
 vOkHrxuoIduaMb7GLvpo3MmGiVRv036F47OpmG9rdSFOsdn7SyjIxZ9CSRqJVGqEL/TEeohgOZa
 37ZAW32HomjaTc8wqBr2IzQoZ57mdOl26R/ZwIOixAsyjgws5JdByMIoKFCVuB9qMyXqRfqLNAy
 vKRLAzP2wszkWURZ3f5yVOY8smaSSfC3BcEVVUSyPCOHQwXS0ceRFn3m6bmR3oEQKqiNJGGAmJy
 75lL9ODgoUXGD0mzDayxzBDzpzYe95Nzo1aVMkpWcLPpRLiCABwmNMxbSkSPnlhBXEYwBpM+5MX
 keLoGhJjmtieIiShdvxcnPJLXJfyvPhWxOZzRh3D0VrQV4sdbXIfF6j1oFrS2vI3H+KjrThKPGI
 a+bjAn8bkaeorNVPtDPOGbSE0I6/uYgGAIUx7hR7bHaNv8i+Knyo1PI5F34PehydAc734jYJIfT
 7vncBbj92ycN/U9E8Uw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28d065 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=amYGazbRMDbzFMItDzUA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: HuLIko2WNcYUdxrlmjchQKUEPt8405xo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019

On Sun, Dec 20, 2026 at 04:38:47AM -0000, Tyler Baker wrote:
> The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
> while the engine moves request data on 0x1681. The crypto and cryptobam
> nodes only list 0x1689, so the first request pushed through the engine
> resets the SoC.

What is the setup this reset is seen? I would like to reproduce it.

Shawn

> List both streams on both nodes, as on other Qualcomm SoCs, so the
> engine and its BAM share one IOMMU domain.
> 
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Reported-by: Bartosz Golaszewski <brgl@kernel.org>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
