Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988767;
	b=JxvwqbpTWBol8pkT40tUM0+ZaV+ST6QMeZb1rutf743Tuu9Rd1fpYePe400sGYgorcuD
	 aaENeng7PB1oQSGQg0UE2I/ictVftvwILZH5+0KK7BXRZmFCotK4LL0yWQ44dooNJBLHl
	 ZLXt9PuejOmpTLibXyFbzO4NXE9CgwNFAk3vOb4PeealhDIg08LpNu0po8oANADUYgae9
	 k6XJ+X2jSgqSUOylCeuJmrn+N24HSKB5xdqX8iAmB/pm8/ssBJJNxb07vcuqCA96usV8G
	 KvXjWRVRSxHt29R3iDW0BhenZ/X78k5GaGmVvmfNofsaLJp3YWi4cn3DXFE+D656UXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988767;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OXc/lI/quuekNTUjBO3TVKRS/yzkIneF2BlRIsUuKmI=;
	b=OR6+sW+txD2E2bmFjmkg4IwsjhwOEU2lagOBUV4hmGQvRiuVSDyKYkZgJXV+nFqeadEd
	 cugOWvkbdm+elH1LvZrM2NTYZHi4gZ6LCG6ISHoEOtdCtxgf81+VBgY3t+bKIjGHmvfIL
	 BgN5L77oMSIosUnf9dGOc3gXm/xYdStp6vrpMIPHimh973Gf69IW+U92mPv1hTcOw+ZT0
	 +4Cj+4uErqp8R8Z8Fl1hNMJu1O61UnxKn630sNyHhv5Oy/BD+km4DtDiHQ0QMlBqWmv8A
	 fQ54WNJ6oArl3Z682db/+j4xIdYQE5pCa/rc57GRaXvcwL4Bo4TFTpucU4gvo7bRf/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dSQfA6yE;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FB1C606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=dSQfA6yE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=OXc/lI/quuekNTUjBO3TV
	KRS/yzkIneF2BlRIsUuKmI=; b=dSQfA6yEHvmI47TdaLD8Jnx8/eUM8YpZIlw3D
	UO8skG92c/EVJgMXQXuQ3iqCPclOreVKLCYy+RRt8NclykMbLlJ3S4zbObdym23v
	DN8z2zY8AhfLwOMAq3+/mw2eHE66P6kPXa8PO4oJ3Hr7SsnW1m18E/YkzA3ns6uN
	pxPbgU=
Received: from [127.0.1.1] (unknown [114.214.195.61])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgB38DRL3xtrzc5RAQ--.892S2;
	Fri, 11 Dec 2026 19:32:27 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
Date: Fri, 11 Dec 2026 19:32:27 +0800
Message-ID: <179698874774.1667666.4741266810995192716@mail.ustc.edu.cn>
In-Reply-To: <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
 <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
 <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
 <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
 <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgB38DRL3xtrzc5RAQ--.892S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF4xCr1DCF4kWrWfuw4fGrg_yoWxuFb_XF
	17Cr1rG3WSqanxZrn7Gr1fX3yIvFWqqa48Z3y8tF10y3yIvF15uas8uFZxZw1q9ayFkFyD
	uFnagF93Aw1IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbxxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIecxE
	wVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F4
	0E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1l
	IxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxV
	AFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j
	6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU4E
	dgDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2sbNiRC3QBRsp

1/3: the INT2 sentence is wrong.  What that reset is, the commit message
of the same patch already states: DISP_CC_MDSS_CORE_INT2_BCR, the second
MDSS core domain in dispcc, described there by its own GDSC
(mdss_int2_gdsc) and clock family (disp_cc_mdss_mdp1_clk,
disp_cc_mdss_ahb1_clk).  v7 makes that item read "second MDSS core
reset (DISP_CC_MDSS_CORE_INT2_BCR)"; if Dmitry knows the block under a
different name I'll use his; the reset we assert does not change.

2/3: the call is on one line now, 84 columns with the tab counted as 8.
Both land in v7.

Assisted-by: AI language model for drafting; I edited the text and
checked the register names, the decisions are mine.

Qianhui

