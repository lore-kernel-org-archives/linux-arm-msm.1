Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112938;
	b=Q9gZLD7b6kLv4y99Qkn1GoQg8kgY3k0cXryZmTOyUH8kOFFIx501PPBtXwnTvTnrxTZk
	 xZAENrIp10ZHecdATs6JO5q41qyYNJCvHrdYCNs4qPnzZD+tvM7AKdJAg0+KEcgklhBx+
	 Uxi7I/3zzSE/7vDTg2s0L8IGa/tZTxrx5VcSfMjjM+yikuu9tZ5zv0ptbkeMns6cPqfIw
	 Z1ct6WWg5rysbBsp9Z+weIt+GmFHUlr/6F9niNJKrAysC/8VjpEAEstPbWQwCRmMR3Jtn
	 tHlqQ7I1Jhg6iO7qyIPzc9ufMT+W8dbmtHaHjOrrY0O8WQi1kFOzXSBKqPH2QCgz4LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
	b=clJ2TLTghG0TqQEwsA1K85tmmlpcZs1+IwW0o1DC7H5n8VIGajPuXDFcj0gWR0lEqIGo
	 iv5U967zXKkxoc5lMFGWFtT2Bvkpp5Do+9PblN/PkgE9QvvzxVGDYz7uyZHuoReWek0L+
	 bnsRoOblqP0XZv8Z4dca9S36922AhB6xxIcFj8qkY5UrGUX3fwPRoMt0cvv1M68yc2+nX
	 NL2HhCvqZIl4G9IdpbfUcZ5X7e1xuNefzRvW5CsL2AhlFrnzQ1yMo1Zj2WFy7wFJfsblD
	 bQ+5TPKYv6ClwbZUZgMF1XruCKydww+LWZePdVqr7QSJZnMCJjL+vjyGTJqNzfRU1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZAuVeKg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92223606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92223606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+VsX2zw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZAuVeKg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93PwK1000212
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=; b=S+VsX2zw+7RAkiJJ
	iiqSLBqHp/ozCVLBtSyDirOVNCAOfJfpI1mmeAwvhIxiY4abEuproGlxBVAl+TJC
	BD6S0G4WI0zsQohL74DK6TUfG8eodOz3p2DaBOG5OFUQOfooyYE+q56oUBXGeJnr
	0szbqCneYMU0Ae1ovStESLpLbmPNXksUD0MYbHOCzVlt76dBn9JsHFIlQEeu8Tad
	34+21O2oCY5dsTTjN7oVWZRcvlkjEgXl4aGsK19kr9gnhXD+i+y35Nd/WhXhzzy2
	F3BBI/hisWErgwuZDMixQHNmkoMbE+ZQqlX6RyzM37tcaklCiIDp/ufNFKXVLyfV
	+mN+0g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtmwq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:56 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c68ac7feddso5998382c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:48:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112936; x=1798717736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=KZAuVeKg24cd0LZKTVUFZ52aKP0teO8sp0/dJCoHenSWr4GZrtkDVQXMbo9M6E7H1V
         tSZQCsfP/x+oLCHHOasyXdm/+j48HZvwKGHKqaCxoezKgADnO9a0V8ee8C7eB/JLEe1b
         ZctuFFBvGxibHBBZDMn9iMdFizWdQfr4WBVH7y98feVBCKSRnVCFs2WHy7mq/Nt/dPyO
         SHam4suSJTJONLhG5ELxC+qtwutYubmeEOJxJxbwMpmSwR4UCR0/hF1rA7bUQIjmD97x
         xZI+QC3QBmJQcbbKZ9fEqd0ml800feKf0YO8KMc1Rpbk/FrnOiNd5vt8N8LqqloyQMtD
         xLdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112936; x=1798717736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIfEubddR2pcpnMGyBUcV0RpWLk27H11lQvg0UYImfQ=;
        b=TlTLEtf2Rk48fxZl1soYtEmk6U9eNkvHh8CkYztFeAvYCLCJVMdhzLp+x2mabyirjK
         O/l8veWvi4mYiD6lGhha3ZxypZ04xUl+O6SaUOF6n/bL7+2abuBLN2qIkQkOgk64c9wI
         JFSoQgd+o2996FD36WpD/IFglKHdIcv71g8si/eXRfDClAjEP9Pnv6/0KT4alZwunPwQ
         iu5f5iX5EWdd7twQxzy3itlX0QAvGfOOIqCsRhS7MM/Z9lbc6QApmIgxeV3iN4bjaV+k
         gpaz9JIkbmzQqgE5nPhNGG4kufAjEGPG2ftb+D5xW0r6h2F+qfqt2crE641k1uUibSEQ
         ZPvQ==
X-Forwarded-Encrypted: i=1; AL+hErHgaFbd/ySqM0hxlCviN21I4/hJ+QRI+7DT6lEqyVEUyB1fJpLHrWlsWCf0LrCEBxVyrX16Tisx2xH86GxX@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Cdygy+9X2OZuEeJwJ8XoSDVhRObMX43jbwege590ffbEG8Ls
	c4F7eTIQmVAUFpIHHaPFs2+sE9nl9XhVCShIxIDxPhY2clLMpDJ3X7i/SCzU00Pp8UX9FijLOO3
	rcrOy/srAcPxMtyp4+zqF4kOYBJe8p38ViwyGmKPonrg8OSvLkxVMc5g+twRxOtm12RAw
X-Gm-Gg: AZFdTZfE/NxkbzE6aEaHsBnoPV7XTY+FI86NVWWA32BTiGpH8pXYWz4DhvC5ijruoGN
	1eKcGgrVSl9id7et/E+qRmp4ujZ4Z0yEVjCBF9GmKMeYmUtVUYqdTAVBDnDMt+9REQv6T0KysIT
	5oHB3iNc9LYTW4hienLXWhFU9HXrqXhVeW/kaQLcDr5L3lvdG01F6Scqz43QAZ1hxbzcBI0woZD
	0Mvz0lbNeBtuHHN+FRaODj7xXUcuHRw+cYM5ydzyO3MM2drdI5wIJfewt7qgtLpnPJkN0cAhxFr
	Gvs11+rsXN8YKu1ZGLGNVXqAHHta0ck/k6lth4cuXi8GyAB2DN/z8KN5nOcTdtW350vIXHP9ggr
	VD8PVNI0i8/Hc846zVbYic9ZYnNgHCjg0ozpRtpUxiaIaz8IIRqTXDYmO/R8vfu6Wb/mnLJte5b
	ae8oc2f+uZqWFn7e3gBg0=
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867586eec.9.1798112935584;
        Thu, 24 Dec 2026 03:48:55 -0800 (PST)
X-Received: by 2002:a05:7300:5bab:b0:389:ade8:b005 with SMTP id 5a478bee46e88-38b182068a6mr12867491eec.9.1798112934787;
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:54 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:40 +0530
Subject: [PATCH v9 3/4] iommu/of: Make OF_IOMMU depend on OF_ADDRESS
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-add_iommu_ranges-v9-3-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=2526;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=8VtOi8S+vuKc7RA+CVg3aczf+OtltBZNKbr3XIYNYKo=;
 b=dCRqOcMpMGOXPlEmA2r+xmLT2gOS+yXviYQB1iXR2yVdySOUdJuqT1t3ULEPuJa+XmG4ZRbHw
 6NjyoV9hJqCDq6yPiNI5Klv3e0MR/XeH8LPAoL9S5t3o1iRo+Sg/5Jb
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX7TFazk2x9jm5
 k4c5wC7gy0mBATHcA8fmA2NspJLwMgYdHQSYSpQIjEA1ZrHrcNjE9tPnHQ76JXuzV5pDRzthUZv
 a+gToZJRxS2lygNsUqEV0Poxvf5W0AA=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2d06a8 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ntQ06SF4OG-o5Uha_HkA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: hT-5aktDQ14rLZkiRjwf_1Umi6ITK4_t
X-Proofpoint-ORIG-GUID: hT-5aktDQ14rLZkiRjwf_1Umi6ITK4_t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX3S0Y00Hwq0ft
 gll1dx02P0vf4zb04mfTbphWpWMZqWAalYQA9RIt2po65Nay85XLD41aLg075JjcDhYYtzy/7hW
 qahaC6D38nF9tY33boaBWnAFcwn4BC7V6z7ChPl8On0xmTcfK0IDGbVPKiXKtD6SgKjSJV7GDAz
 Y6A++kOkIljIQb9QFTslo7bBw/Ng5hxCQzNYHwXwrU6EtWwctN5Gc/Ez+PZFxYwGWZ2IzTU2yAx
 aDLcxoejDTfWdDDA6IPx3VxVmPJs+iNLeXpUiZwBW7CTcBwC4ye6E/BctkhKdC+j1iZDJgzHaKT
 KL2QcD3ED2Hr+EPL7p2+d+j2um2+EwJlLGbONwHAzAw2uutyImkTy1kSAQyIao5Y2wfL++6eA0X
 cq+Zud8GuMc2V1AAF2aoL0x4p8MbDdb5NULrFYzmPWujwjA4VVG6EbOkLMBkeIQVuabrIbwPFID
 F+/Pd8+3roQFH97aLFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

Currently, the OF_IOMMU code is built when OF and IOMMU_API are enabled.
However, the code also uses OF address parsing helpers, which are only
available when OF_ADDRESS is enabled. Since this dependency is not
expressed in Kconfig, when OF_ADDRESS is disabled the code relies on
CONFIG_OF_ADDRESS guards and a __maybe_unused annotation to avoid
compilation issues.

The only architecture supporting OF without OF_ADDRESS is SPARC, which
does not use OF_IOMMU. Therefore, make the OF_IOMMU code depend on
OF_ADDRESS so that it is built only when the required address parsing
support is available, avoiding the CONFIG_OF_ADDRESS guards and
__maybe_unused annotation in the code. No functional change is intended.

Suggested-by: Rob Herring <robh@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/Kconfig    | 2 +-
 drivers/iommu/of_iommu.c | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30b64e21b8db0db1d5bc268c04f24b..c1e97bd885f933cae45fb7806183477f2d64cd5d 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -147,7 +147,7 @@ endchoice
 
 config OF_IOMMU
 	def_bool y
-	depends on OF && IOMMU_API
+	depends on OF_ADDRESS && IOMMU_API
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 5c266511db78910d6fd221af5437cecff4931c22..6675fc900e6c2d55b34c61dc9effaeb48e24f18f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -167,7 +167,7 @@ int of_iommu_configure(struct device *dev, struct device_node *master_np,
 	return err;
 }
 
-static enum iommu_resv_type __maybe_unused
+static enum iommu_resv_type
 iommu_resv_region_get_type(struct device *dev,
 			   struct resource *phys,
 			   phys_addr_t start, resource_size_t length)
@@ -203,7 +203,6 @@ iommu_resv_region_get_type(struct device *dev,
  */
 void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 {
-#if IS_ENABLED(CONFIG_OF_ADDRESS)
 	struct of_phandle_iterator it;
 	int err;
 
@@ -265,6 +264,5 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
-#endif
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

