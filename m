Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133911;
	b=LmdBF+V5cJCAwAq/mGWRIw2c5+37pw6SzvanTnpaLWQi4d1wZ9MXbqHrqtzXyrsqPay4
	 iLmme6G29GIieBP7aRb2k1eSTws+03xIiRSuRHW31C5uBW5l/m5EtvvEzjIRsL4p6Fq7P
	 lG9lQJqykjSdWZQwfovit48RFKHOvYW6snsoEef/Za3aMeWusYYQ4UYqnDWy2Qdz+phQg
	 o1UYAvxyVdkxPTFWG7YHK50Q2dadXRaADCLVLfov+OUWnnq/YWHkwUb/5ZkVuY2+dHKJq
	 DzD03TpMJsGixqo9ZFRqhu/JnLBTl0gCi3mPpnUTeMdCZyXDwaTkQKYvMFx4gPfZVSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
	b=bcZ8mwN/KNF/8DqsO+GkPMBF4JVP9vpZRUufBbCCR5eVZBXDrD5eALo6K5Ye+PUutp8i
	 UoLwUTRRHP+Mf24Ln+dBWf0r+0N6TkvrbiAsOMcvLXp9hyANoubN1IkcJ1reSbH/EAZe0
	 S31rcNGpDNusRD2wrUc259s7Du5jFkiMhRJOzNyBAH9UTndp6Hoieq0BbgDStJpYqJaRm
	 4dFyLzFceOzlcisGWpKLv9671GLMIOmGmrGWy1Q0WlBXqYT4g9KlRmCX4zi8TM8POkmjc
	 rciH205WavOAEMzK9FgKp8VEhqSHDH2n/r/LuUeB0pSldC9ghZXSQ4PHpPMiFByj64w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBM62ttf;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D99606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D99606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBM62ttf
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6893226eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133911; x=1798738711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=JBM62ttfQVnGkaFVr8Ooz86ZpGGfUi4PVVqthQQaEaX0E1emcl8YC70+CwVwjqu37P
         b/c6/fcR8RkGihOZtBQNBRotNgavpPSLWNDNDl+7B2u24eiWhxv92A3dStEWfvRtOpga
         WOANAirVpsaIlIoaJlWL8XL/U5lsICUfkxp0ZuFqt2HROUnAMQU77ZoK6s92Xfc9VRwB
         QDWHIZiMOubXR4ZnooQ83NqyTly6NQPWYeePQA2gB7BAOjyQlO8L31PNwXd1ShCfYCUI
         rBBPW0xzkp1Mx/MJrluvAqefYlh2qCzBqiO97+U+RjGeZ8ut/pnv45hr5EFUg7mxEM9w
         +hzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133911; x=1798738711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=24m4ds3wMxX6c8hym7oW4aplDmzAG0cIbNbY1kCc/lk=;
        b=FaWqeB7jYKSOL6E0v1o5KKRVrcr0Meq4+uS19MCOEZjZ52VMmWVRLL+fBy2GswPXID
         wDbiVbwXFtsPKLQllZ50iAzPa97Zz0YmPLDVF4xK+OZ/m+aQESdIXh1i5C2/ToIFo1fz
         GR4U9QXcR5lBbQ7sKhmr9+0ya9My6of1W/SPbeFCrR0bqpio7hrpXwUTFhXt/+g8xh3Y
         Dr4sxkxN7pcn4sbqFf6X8jSTE2N90AkazGA8p4qmvNpr9vfa6zxvJBUXpf5fQB0AxCvb
         9QLKopJuCN7AA3GpoZ8cqs85hAgtlzJcaepcIancypnwGsQVbuQxlDOTm2x3Z1bclx1T
         44WQ==
X-Forwarded-Encrypted: i=1; AL+hErF342F2mRRWV0hiVVzbnMGgWk2xnmJGv5juGzeMqLJVmxCBon25Kq/VbbTlO1SNpetvVaSh9okal19DY8wB@vger.kernel.org
X-Gm-Message-State: AB4q+uFFdw1T0BEVwDkd+G9s4WVQJqsd6y64LLFvFMIsblN396AB9hPM
	tRApUsipSsNLykb1eC294/YhmRdvBZOiZiFu8uNjqxrCX7UmmtoGkegc
X-Gm-Gg: AZFdTZeUENZ4bmVOBkZdypb4Hkru13S/M2Cq3WzYFaxPUve1llE3zKDlxKT/bxn01V/
	8febVQpALWwVyf8fTu1giR1lvGyldLBUXBsUc0Ayh6JtWS2bxSrupiYPlEswUN9/XPC6HahUPv1
	lbg01q0eECB/oFPnCjDSxLD05xCwWletdDF6LUVZ4T1qShSY9d7OpoxP178s5qt/D3HUT+P6XCh
	08FhBmvuPk9JaJMe1v2k0hKPyjbBb4v6wXqfefAE5I87wtjqFGUDOCoP8ZsQbq59CqKr5Xju3ox
	h+2LVkprSXx2rGEFneJ4unrMeLI4EYN1sEIM1lv5GETMcEZu8tGKA4LKGe6V7p41Ju1wXOA+8vn
	onqmE59IAl+7w7PvZr48hmNtrAohKatzzuPsWQfrUtXKgtzVpL0C0llAUTQyO/FSdgj9ylssODP
	7UXYb8BBazHJclTl35f3pCBw2/1jS8kwebCQfOoTV5/iK+bCMS0vIAalNtd8yTtNj0A4qRMQRK4
	Pk5Xq5IqqBbPkHxYfJS6lg2QbV3GWSXNAHO5+LjZcmqEOOLqAh3IhhWe8rXFeP2TALqQwWdATE6
	oblr+QDzRk8pZWqGTbmsRo9ymdnJ2v/fejfRYLrWyZBkuLXTC87aXKx9SjIv
X-Received: by 2002:a05:7022:b197:20b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c9b2109fc9mr8253473c88.2.1798133910615;
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:30 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:58 -0300
Subject: [PATCH 3/4] iommu/arm-smmu-qcom: Vote for the interconnect path of
 SMMU-v2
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
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-3-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=1546;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=TbWCSZNHWV10pDJB9P79nSFBkd0nWySjKlWDagQ/+d0=;
 b=+rRJdOdEn9BAcjgWG8mUVKVzPEJ8bnwj36M27TDQ22x2UNTfacAP8j6lJ99dfLPuNfXw2Qi/B
 8tsgaoWzqO/Cer8WI5xTwt3rL7OokZfcO6aCZI663PqgrUbZr9Ak+e7
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The MMSS SMMU of SDM630 needs the multimedia NoC's bus clock, which the
interconnect driver manages. With no vote on that NoC, a Motorola Moto X4
(SDM630) hangs in system resume when the SMMU's clocks are enabled again.

Get the optional path of a Qualcomm SMMU-v2. Except on the Adreno SMMU,
vote on it before the clocks are enabled on resume, and drop the vote on
suspend. An SMMU with no path in its node is unaffected.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 106dfd4032c8..63bdaec4235a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -687,6 +687,8 @@ static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.def_domain_type = qcom_smmu_def_domain_type,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 };
 
 static const struct arm_smmu_impl qcom_smmu_500_impl = {
@@ -805,6 +807,7 @@ static const struct qcom_smmu_match_data msm8996_smmu_data = {
 static const struct qcom_smmu_match_data qcom_smmu_v2_data = {
 	.impl = &qcom_smmu_v2_impl,
 	.adreno_impl = &qcom_adreno_smmu_v2_impl,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 static const struct qcom_smmu_match_data sdm845_smmu_500_data = {

-- 
2.56.1

