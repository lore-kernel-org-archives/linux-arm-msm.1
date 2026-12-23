Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017872;
	b=OwrGoNxuwcXGskZRGBZ9mMSAsSoztHV6eJ6Ustn82vuWpcBZgs6M47FQq16XwKiaC7f/
	 EpNaBegvImBM/NVGH40RYqiJneyWClYI0BOetrH77HrLAWJ/w/zUP2s4Aj0To45quYXxw
	 EV7rcfey3oudkNimt0kgjVvC3gP+Yoa8zwuVDbNteyPhBB5oY4DUyp0NZmsv3emjwrlbt
	 jejmqQXAR24Q7WjG6df4rIHyuAdsorn7PpeKajviXo5LOxk6/O8SMnjmNbX4kLSmm9a10
	 UKVpV6cwahYO+V+w9od01zu+Iz5ayIrRwV719pJFOJNG2+KgS+S1JK8Q1+I8uaQ6TTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=05WeM7pjXtSjCNuPCq+0IO6m9IJ7OkeL/m/Dce8oUc8=;
	b=v7CzsjfTYyhLS7BC4MOVWA44abMNDVF3yqVLYPYg8kqTKJxULZRi55KR5G3pjYybXt8P
	 0qMRf5PmmFR//IuDvq9ABlpK8r5eirusioH+MyR6br2XGEPtIrD7WdqUHr7q090B+Rs9k
	 dFTyIjvPwkjevzKYC59qxuiHSbY+vBboC1R2Iw9rYkbk3BlxB/CS37ti3pBCsDsZo0xvv
	 ubfEJQnGQ4siB6LdhJne7bEox1Q46PPUSN/mri+N3KGyET78WEP7nnrqYb+n3wr0gKcQQ
	 qrNXWMqfEChB9lhnCKAIx5/n4Iebrq3Fr49atqiga7ishDsEeKsmeF7+dhYUf4vr7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="T+/wBoFc";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D10606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T+/wBoFc
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so1039410f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017871; x=1798622671; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=05WeM7pjXtSjCNuPCq+0IO6m9IJ7OkeL/m/Dce8oUc8=;
        b=T+/wBoFcOIsGM6k2x+2pX6gXM/nVlwwtmGBAW2/oLWXu8eDRAXGgLo108QG56k3n2D
         KYrW+cfr0PTkBbxPg9s9zv2WU7SGaTkx/4YiUV4yIf65QkJUK28zpMGo7PCB5pPw1Vr8
         yY3p7+X6aFiEZAEdiQfX2u/1v7PAfU2sVjhr1GeoeJhHpDcvhtgra0ei/v0bOUAIPl9o
         nPotstfQ4EYrCmAVArJ9MrbdvPD7PhuT3LcKI2R618oU7w1TAHL/M3x/1IDNGjRCdB4Y
         qX/GK2AytUJHiXGKZoGOJ2fG3Q0opnKvkdGmimpAEQuJluLZu/tfaipcFTsAYSHCw+K9
         Yigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017871; x=1798622671;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=05WeM7pjXtSjCNuPCq+0IO6m9IJ7OkeL/m/Dce8oUc8=;
        b=M0GJY1E3IH1pY4STKn9unHdwetLVk7nNz+slpUBNjd9nPKGPKBDogVQDW8T3Xk2yaJ
         zfJU8TyvK+Hgu1ipd/ljZjwrrK75C2CDjK0Xbuebn64rxLdvHbUrexI5ElkCAe5vIlRy
         envWcKKDmZ/jrGq8PW+WpLO/MgLkn2RTJIL+DqdqZIQj1Z7x3qXGWBxBfA80/qzTyYqk
         rOHcHes9ux/5MAgDNK0vJTJ2l9fMoBz+YA5V/62j7s/D6Rw5X5foyEWLDrgbvrnM08Ni
         +NyyLC/tRnaHKZ2RggaNNRwKJ+zFqVn+WYkLsEmYSSap5DfsHnFRROOu1iaBLPfcCUPt
         3GAg==
X-Gm-Message-State: AB4q+uEjNh1hG5C00hO01XhtdY0bH8wli14bTrdzt4jy1l7GtQbob3DB
	goSrO4BVA9g+8IoGeKBkZj8qVt1VdJeO3ug4FdJ7YJdAcPfG7L3h4BvkXxj74ZKo2l4=
X-Gm-Gg: AZFdTZecbpAhW33TDPtoWSkeC1xPlOFqQ1BVrzAFFeIIGap3nePOv7P9PDIXVT76pfV
	q6/jvXMikLiASrPTQ/v4MPNMLiM/5/FhHmSBK3GgrFaTVedvoQpLm4Hcv5sc5zozRDoPcFqHnF8
	zTHnogj1KoRfMm3otPAf6MKskRoXO7GVfYMa+oonYXC8pFTmVtl1I5/h5rOJG/zsRhBzFQnym1o
	ajnitb/94nt68u7MIvj+a/mp/jMeeLxnnxBKn5vBffkbJwfo/9eYogjbjL468SXOQPmgV8XMEUi
	rQak+EXVCCSeTkRlbYvETa4wUCsw2/1btxqbZbEGTUBetgrpihpEPI7yucPzhCKxOm/BMXZkD9a
	BJ0fronBXFUgp5UW2m8C6oCrnotUPleC+ijfcDlO4xj+8+iMzC64wAl8Mc6fmcQhQN6k9UoiyrV
	7XI355FsZdkP7oQaVETXbShpdM6JmtYHxhx3rn9vRNN5gsccVKWMJQiO+YyPLCC/ctDunPnAKWn
	qPDn+qqcIf5LGeY4rJH5sazbirPAAIiVgVGTgtgP4c8hi2DEjW2qd2jznseDj2Z6iC89y/qMV9g
	coE0akiu4QLVccmq0D1YkqGSTI9C/woZY2Nb2ZA40VP3S8v+qV5YOw/xqHhSVRvtM7kIywLGWMo
	fspH5ur2MP+Y=
X-Received: by 2002:a05:6000:4905:b0:4ef:fa23:1529 with SMTP id ffacd0b85a97d-4effe8bf817mr9436056f8f.20.1798017870532;
        Wed, 23 Dec 2026 01:24:30 -0800 (PST)
Received: from arrakeen1.home ([2a01:e0e:1001:b7b9:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm14000558f8f.34.2026.12.23.01.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:24:30 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 23 Dec 2026 10:24:15 +0100
Subject: [PATCH] arm64: dts: qcom: sm8550: extend the AOP merged region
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
Message-Id: <20261223-topic-sm8550-upstream-aop-merged-region-16k-v1-1-fbedf360fa36@linaro.org>
X-B4-Tracking: v=1; b=H4sIAD6TK2sC/yXNQQ7CIBBA0as0s3aSAqGoVzEukE5xNLSEocak6
 d1FXb7N/xsIFSaBc7dBoRcLL3ODOnQQ7n6OhDw2g+71oLQ2WJfMASUdre1xzVIL+YR+yZioRBq
 xUGwNVMMTjdEnNzkyNjhoxVxo4vfvdrn+LevtQaF+F7DvH8Vnl8aPAAAA
X-Change-ID: 20261223-topic-sm8550-upstream-aop-merged-region-16k-33297f7e35c7
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sai Prakash Ranjan <quic_saipraka@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2671;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=1GQDjaFOG5IzOtiYaSRr2zlIdNYUe6UxGiEF1cFfOas=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrK5NE5+LuYdbsawECGDQsE5931IUW8iVuhGMgl7gc
 CuIPEa2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayuTRAAKCRB33NvayMhJ0e8QEA
 Cj9hw6RjSoAh3ZTa95DEG49tgA+ov8KKp95jd4YV3alSbBLZg8SktOwFPmaZJevN7Q4uFrpxQ1U254
 /ezlPkmT8ga+E77Ihxe5ESKyXO9mstHu5P1LRK6zlF+i2E+ZMhpvATX3cQqDvdNGueEPi2ZxhKUlXl
 Rz72L/j3S6qA6hH8vDr98eVbaBytFDGDlWyyq4C/KC8cpufpWg9d4uLXXHoCNXnThLIM6tIS1+nlUY
 dbhNG4ZXdgfkAlqYSpB1dhdzlGI29LCaQp8RmdDxseeH73aLYbVBxI0Wjfe/f0ZeBMfXoiqPMPkUkT
 T02LBnicPPBdjf4GoyuNKvAZpZeHuTljecKjo01p7DDltsuW6lhOofFHeh9F5XnF521+mPMaRfjWo9
 Zgw+wH1o2/WAWwWH0in2aIsSgNT/C0OmP62EtxAhnrzYrguJMo0C/G9Yfyfu0WZrFCO2JGjwzs0kXC
 yv3aZgE+PyuO4hEJR4ileyWs5nVIeOcV5SJuwLPgcJ2G4hcetn124a1EYxdA9OZ6sqE8xaMdrPImHC
 s8X77d0zYQHwzkWuitG8yDBi6PwAZP/DfqOzEMCw17C6KDrgOimObL1YP/QFBI1t8bBS+VBHpIxJv1
 X5m08nrujLfEHxvhrqfwsfzWEQZ6iY4riF/KET0vytqFh8F/y7127WTWojQw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The aop-config-merged-region is 0x74000 bytes long, so it ends at
0x81cf4000 and the range 0x81cf4000..0x81cfffff before smem is described
as ordinary RAM.

On the SM8550 HDK (UEFI BOOT.MXF.2.1.1-00309-KAILUA-1) the first 16 KiB
page at 0x81cf4000 is protected: any write to it triggers a silent reset
of the board, with no oops and no significant entry in the TZ log.
Booting with init_on_free=1 resets a 4 KiB page kernel as well, so the
problem is independent of the page size.

It is only hit when the page happens to be handed out, which depends on
the page allocator layout.  With CONFIG_ARM64_16K_PAGES since v6.16,
change [1] shrank the pageblock from 32 MiB to 16 MiB.
The pageblock holding 0x81cf4000 now starts at 0x81000000, which is in a
memory hole, so its migratetype is never initialised and stays
MIGRATE_UNMOVABLE. The page is freed as an order 0 unmovable page, and the
first GFP_KERNEL | GFP_DMA order 0 allocation takes it: qcom_tzmem growing
its pool for rmtfs_mem, at ~6 s into boot.
The page is then written and the board resets.

With 4 KiB pages the page is in a MIGRATE_MOVABLE pageblock and is merged
into order 2/3 blocks, with 16 KiB pages and a 32 MiB pageblock it is
MIGRATE_MOVABLE, and with 64 KiB pages the 48 KiB gap is smaller than a
page and is never freed, so none of these configurations allocate it.

Extend the region to 0x78000 so it covers the whole page. Reserving only
0x81cf4000..0x81cf7fff was tested to be sufficient and 0x78000 is the
smallest size that does so.

Note sm8650 covers this gap with the same size, so it feels fine to align.

[1] commit e13e7922d034 ("mm: add CONFIG_PAGE_BLOCK_ORDER to select page block order")

Assisted-by: LLM
Fixes: ffc50b2d3828 ("arm64: dts: qcom: Add base SM8550 dtsi")
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 03f6d40edea7..309fb161d844 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -876,7 +876,7 @@ aop_cmd_db_mem: aop-cmd-db-region@81c60000 {
 
 		/* merged aop_config, tme_crash_dump, tme_log, uefi_log */
 		aop_config_merged_mem: aop-config-merged-region@81c80000 {
-			reg = <0 0x81c80000 0 0x74000>;
+			reg = <0 0x81c80000 0 0x78000>;
 			no-map;
 		};
 

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261223-topic-sm8550-upstream-aop-merged-region-16k-33297f7e35c7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

