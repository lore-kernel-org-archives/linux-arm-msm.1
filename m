Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112947;
	b=JinYI8hJtjdFvYcN8bMik3rJQvnwpPfLa5kU8P+VbflcoQWhnIFiVCc1yOaDp0E3lIyM
	 IuqCjonZmRdkUWHR01j3PUaNgGpshsroN5jxB4W1IatRDpir6Boeerz+zkQ85iROU3uww
	 uldqQThe1sVX2mxZDfHAcPq7pfsS0kt5dKK7Pp7tIKTw9k50M+cfNlK7hGFj5uaT+QUtI
	 wCBMP9XmlBoSenKsMTJgKUwf7xh3BAxtT4zIRmcF0DESCAF0eQexiegtMR7jQJ1p+1BD/
	 Bq8hZUSJQr1L8V+LNc+IS9jTyiqEqDqdkt0DcKdkp2BtNU+25jwR3SRMWxlrJgU3gGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=;
	b=ka6bkciLlOMJ4wKHgN9DKGViqK2567PvCMfYwibGIWZH63+cL8kMQ0F3sKaave3zRuNS
	 S1jWowx9BI/zYo0YuKogygH2wy39iOZ/qwyivWlDGJVdPw9upqdUW7FiOJdL3NctaEyjs
	 I9j1Re33/VNfKQInwcAdzP1Et4F1NpnOvDliABD9m1MKnqfa5yLhmzUyVguOOFaqYyZNJ
	 FMqaDcCwaQygWsybp3NoOqIiW3kMO11xTj7Nck8XFp0hrtVNYbf7WhKXsjCkQZHEGPJJM
	 2pa3ME2v15DZkm+6lcN9/I12xazy5L/wj4t6AZbOO/beH9URdWLm2fH7zcRqNC+4BTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="c48ke/54";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M95tUoEz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60886606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60886606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c48ke/54;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M95tUoEz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93HbA3249649
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:49:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=; b=c48ke/54iLP5aE7k
	LYkfC6U7lHvJjCB3VeC/fYts7PMZVVlz3C8de6OrwngayU/Mlad4bXsRcT8bFh1h
	FdLLoP/P0krMd6AuQWeHunu4UBpqFkcT3gBo44pBvxrhB1lhY8qLHhHi4fvEHlUT
	FfEuBC7JtNkJ9fmgDDFVjsg8cSI+mjLhrW2DghL0Rd4hvpOb+tsY8rOosPj2lJvF
	do1GJL8VBCFCNZCnfaHBGyG2bIwhtQDNrocn5qM2ubiYAhzg+J7er93GMsDe743F
	1ALGO2ZQShRh1JQp0mr5GIk+aLfa5f1sqmDexY2vDXUG9HcG6tiQBBHJbxdZd9sO
	D9efUw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bv595-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:49:05 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aad61c18cso9182423eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112945; x=1798717745; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=;
        b=M95tUoEzHFSgJVKDT/BCsjfHhgJnfFH8yNXsVGhdZYjYD7+nnQcpcLBgOEDfZ/PtE5
         CXukdUBdzrn5wQd5QTGyuZpFyOOr7gYaWsflAF1lZdwOHYIUfVzZP4Z75nU0pRNVJ4OR
         hJQsPFXLvX+XP8laXDQ+t7NzPmD3Nq2eA/1CnVOg1LXu+dbFZTW+1dVyqID3cq3lOvfv
         wa4qF34cRqap8V17+pTtfJq+Qruw+1BCdzgUMCd6xbFFr+WqZSkHLAN7H1n++fBdiA9m
         qbZ8giLMRx7KYjIh+SsU+rKfBQKAM/uNnZxMMzIwJHGP/dPmMMnzO85z59wrqsLWYUt0
         WKwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112945; x=1798717745;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4aF7M/dhfGbY8LJ9A1MwfEE/t3w6TycX9Nz4FxCyT8=;
        b=rGL1bHOZKLHic4dP3+4scDkAYDbkHeo2nllKcL5tlTRouaFocBmhO6lot3ZRpxRYbf
         OqsS9gWAitjxjHFMm+QuG2FJzWWCeTiWIfnzHUmtLtKaU9Fdh+dvr+bDRTRmFXjXQIuX
         UeZZrkEXGReAOjtfuozRBt4oLG8IwGtrGturf6RYBI24i+T5VwuTW4ladLouy8xKd0Qa
         V5Abn3+QDBheBgxbJsc9u9ZTL3b401st+L6aYpRnxemoSP5U3Py8+UFuPhYi5WI9vTad
         YH+A7A1wBbhj/3wVjRYZRUo9jaG5AMs3ii52CU4aj3+gVqkdwS8hrS4yw8UblM7sF0uR
         PpGA==
X-Forwarded-Encrypted: i=1; AL+hErGo8mXqTAKbOLY7KWCoQC7RzREESeu10WJSKoztbXVqDWSfH4VFcISmVNF/msqV/1FKAA1EZcJd5dH2d4vu@vger.kernel.org
X-Gm-Message-State: AB4q+uEYe9VQdFJPoi1LalhSl1kjsuvB4+0mCEp2uH/v2fAr4nxE2xpg
	hngnSn9ZMKoh+RlPYfnCIizUdhjN009kqv6Oa3fk9sXJCHx+EflAVK89eh1u578V7xfrBDwxvjY
	Oz6nOec7lMbz2vZvh4T2gAmT1vSGHbjaKVojcXbFJALGKoZBeTO+fUyLXNULbh6EeYGNB
X-Gm-Gg: AZFdTZciJaX3+a0seNuE3LuHTxs1K05rjyrP+bpskt4mMBmHZT3gd6bCbtvW88Z//p+
	veq5zCorH7+DiqxE2SMnKbZINLEijQeknmFpxrSMN2dk8B5+AuGGuY43Nzt9ikUphq60XC7B6dM
	Gwqoc3B1XqkYbf7HSJIhh6uywbsnjP9JZXancQoX3jCN12xidyEQqEHnrlXzo7lq08ioroiVUwT
	hXb3vs8h0zrhutxrfxWwPagFoiS6JNu+ZqaCVW8EODXn8nY/Mf27spZEO6dU1B21mw9XvuDKv0z
	tNMQHTMvzKyLKVCSD/m+HX5w7ULnXHakEEfeeIJlAkfem3n/HEfFbeyEdArGSm+Uia5Z3ymLVq1
	ILt+zVnSBEnifPIniV5RbwCMsWPmM7+5jaBcuJ99D4bPmKOGQj4BL5iKh0AGn9rdnLd1L9ze0Hb
	Z/9UPzRNnZMd3SbsS+98c=
X-Received: by 2002:a05:693c:a79e:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38b27967f3dmr8850559eec.22.1798112944978;
        Thu, 24 Dec 2026 03:49:04 -0800 (PST)
X-Received: by 2002:a05:693c:a79e:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38b27967f3dmr8850518eec.22.1798112944439;
        Thu, 24 Dec 2026 03:49:04 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:49:04 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:41 +0530
Subject: [PATCH v9 4/4] iommu/of: Add support for "iommu-ranges" on a
 device node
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
Message-Id: <20261224-add_iommu_ranges-v9-4-9bf2b7ef71c7@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=4668;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=u1I4s3VNtiIAwLAbk30eIJeICk9bVVg7nPgLR05Jw1Y=;
 b=+gAISOug05U1Lj9xeWKsUz94MlhNcMyNVxpSKJ8nuP16OKrDBSncYuISBTPEqiLDq9vO5jqov
 jiFUmkh0ePuDf6PFJ7ZSfEh2Vd95BoIK8xb1OY1rLfgZVk1DjBNFP0W
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-ORIG-GUID: 6zJUqmg-pJO4QtS5EqhGCNQBm1Tli3aa
X-Proofpoint-GUID: 6zJUqmg-pJO4QtS5EqhGCNQBm1Tli3aa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXwy7UrdlH1TxD
 APZtpnOIEUaiOqwXvExO1C8VuLmrjiSinKwr6oq7NrPv6YhpXjF25E7j7g2KgxrPh2KSu2a5Qzc
 GM6M5DgYXBYv5ZKfB7Y3CXw4w0lNGok=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d06b1 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=NeORdnCe0LA2B_GC58cA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX+0GJitDqFoTc
 c5sgWxjZaH4p2vr46aMmN1CP1EOc+GqySJrfV6+tk9J0M1bZpcevDZKPIenQKmrZcMHH2XQL2hX
 dmxreBd1EamrKUmdD/TInKYKZefiGpzxSnR69nfW6SxQIRDTE4UtPgJLS4kLJiR96pnFE877DdY
 6vaF4qWEqQgZO0JUN41B4ek29RHvoU+mmfz9SHEfPvm2R3eu839VEN89LD3AB+R+wdCC4vdFZ6/
 Pl18L0K19+CnDr9ZK5LSTw/YcdyYSrN0PmCmj6FayfS/WqRck/4NLSNdgMBRnMqQptuZk566ObA
 +/wkG0T2RoH9xdg8EqSOY60enBcQTyizu/pYUEFmmDcEHX6uGFIxeLggh6ZotVr5/Ug7mCkVMTE
 30BV08fnhqhTqzalW6fKsgzCUi+OZcHmwWQxFE5T/lk7SukxPAYC/YWhBweRu/DbC7mVU12p5rj
 4m9u/dNoHFHrTPHyMPw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240046

Reserving an IOVA address using "iommu-addresses" requires it to be
placed in the reserved-memory node. But when "iommu-addresses" is the
only property being described and there is no backing "reg" (i.e. no
actual reserved system memory), it does not really belong under
/reserved-memory. A device IOVA range is specific to its own address
space, and does not describe the system physical memory to make it
qualify under reserved-memory. Given this, place "iommu-addresses"
inside reserved-memory only when it is paired with a "reg", otherwise,
define it within the device own node.

Existing "iommu-addresses" property expects a phandle, which does
not make sense when the property is defined within the device node.
"iommu-ranges" was introduced to specify the device specific IOVA ranges
when there is no backing "reg".

Suggested-by: Rob Herring <robh@kernel.org>
Link: https://lore.kernel.org/all/CAL_JsqLGOz7Fh=AsM+g84=Uko10YXU4QN1buApD3CJMkOmsebA@mail.gmail.com/
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/of_iommu.c | 104 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/drivers/iommu/of_iommu.c b/drivers/iommu/of_iommu.c
index 6675fc900e6c2d55b34c61dc9effaeb48e24f18f..32f91c1c8125fb1021ba93ed4ec1173ab57d367f 100644
--- a/drivers/iommu/of_iommu.c
+++ b/drivers/iommu/of_iommu.c
@@ -190,6 +190,108 @@ iommu_resv_region_get_type(struct device *dev,
 	return IOMMU_RESV_RESERVED;
 }
 
+/**
+ * of_iommu_derive_resv_regions - derive reserved regions which
+ *                                are outside of iommu-ranges
+ * @dev: device for which to get reserved regions
+ * @list: reserved region list
+ *
+ * A device can describe its own usable IOVA ranges directly on its node
+ * via "iommu-ranges". Everything not under those ranges is derived
+ * as a reserved region so the IOMMU allocator won't use it. Entries may
+ * appear in any order in the property.
+ */
+static void of_iommu_derive_resv_regions(struct device *dev, struct list_head *list)
+{
+	struct of_iommu_range {
+		struct list_head node;
+		phys_addr_t start;
+		phys_addr_t end;
+	} *pos, *new, *next_range;
+	struct iommu_resv_region *region;
+	const __be32 *maps, *end;
+	struct list_head *prev;
+	phys_addr_t next = 0;
+	LIST_HEAD(ranges);
+	int size;
+
+	maps = of_get_property(dev->of_node, "iommu-ranges", &size);
+	if (!maps)
+		return;
+
+	end = maps + size / sizeof(__be32);
+
+	while (maps < end) {
+		phys_addr_t iova, iova_end;
+		resource_size_t length;
+
+		maps = of_translate_dma_region(dev->of_node, maps, &iova, &length);
+		if (!maps) {
+			dev_err(dev, "%pOF: failed to parse iommu-ranges\n",
+				dev->of_node);
+			goto exit;
+		}
+
+		if (!length)
+			continue;
+
+		iova_end = iova + length - 1;
+
+		if (iova_end < iova) {
+			dev_err(dev, "%pOF: iommu-ranges overflows address space\n",
+				dev->of_node);
+			goto exit;
+		}
+
+		prev = &ranges;
+		list_for_each_entry(pos, &ranges, node) {
+			if (pos->start > iova)
+				break;
+			prev = &pos->node;
+		}
+
+		new = kmalloc_obj(*new);
+		if (!new)
+			goto exit;
+
+		new->start = iova;
+		new->end = iova_end;
+		list_add(&new->node, prev);
+	}
+
+	if (list_empty(&ranges))
+		return;
+
+	list_for_each_entry_safe(pos, next_range, &ranges, node) {
+		if (pos->start > next) {
+			region = iommu_alloc_resv_region(next, pos->start - next, 0,
+							 IOMMU_RESV_RESERVED, GFP_KERNEL);
+			if (region)
+				list_add_tail(&region->list, list);
+		}
+
+		if (pos->end >= PHYS_ADDR_MAX - 1)
+			goto exit;
+
+		if (pos->end >= next)
+			next = pos->end + 1;
+
+		list_del(&pos->node);
+		kfree(pos);
+	}
+
+	region = iommu_alloc_resv_region(next, PHYS_ADDR_MAX - next, 0,
+					 IOMMU_RESV_RESERVED, GFP_KERNEL);
+	if (region)
+		list_add_tail(&region->list, list);
+
+exit:
+	list_for_each_entry_safe(pos, next_range, &ranges, node) {
+		list_del(&pos->node);
+		kfree(pos);
+	}
+}
+
 /**
  * of_iommu_get_resv_regions - reserved region driver helper for device tree
  * @dev: device for which to get reserved regions
@@ -264,5 +366,7 @@ void of_iommu_get_resv_regions(struct device *dev, struct list_head *list)
 			}
 		}
 	}
+
+	of_iommu_derive_resv_regions(dev, list);
 }
 EXPORT_SYMBOL(of_iommu_get_resv_regions);

-- 
2.34.1

