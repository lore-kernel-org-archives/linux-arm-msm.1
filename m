Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912138;
	b=txTlzX49ytKaYn0CIEpYSjl9LJQei0p8KgYyEN6DOqpaMMz9pzgS5FvINHHSljlQ6PU9
	 GdInOEx7ghdFmPsGSS3q4tipnnzWoEJ6O+42pbtvJt0Kg4Yiu9YRiq0kLP13FHS1eUdMP
	 GmusXbdwGJsPo/oVTP5vTGZ8+HAeV9g81znHniYBhod68fx8MW5ktRK4/nRM9ZdizPhap
	 K4mXjh6iyrfrPhVJBOs1mBvswAqlEfUq6RCfq8PsIz7B4HgbF21fyxvNw2MpUfhy2BfUE
	 X8PNtgywHaVcV/J3gOTFUdyZ/ZU5S8KuV9+PFH08iQb5PKnn5NFuWmeyTrOK8T1SdQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Z/fNg/Hl4BkQDJjktjuZmGdeH92EHicCIkP1ZA7SGaI=;
	b=4HIzN5TEM3DdcyAozOjdDw86Qu7ssQ5ljypgghlW+YWJu2ele/zEzThjoDf0KNgOhyKS
	 oW3XNiaFTsisTuaLTQxn+kEkYYDPRsgStuJDUjmnxytbVUe1pU/A6Q53jD1qLBZzW71CO
	 dg73weC4idWJh+bQkUEaNcVxq4D22HqkEOmET7sPqzWOnVcnO4g8LSejMcp08pJn/itNP
	 xDXeakTCGXPFnf5fvpSbwV6rEtrzHk3+DXJw9QtVDYbwy/QgKWixMKRdqRTcehv+ioOIK
	 fgBu3AlBJ8jGjQKViU2kMWLhbc3tk+MzEPGQ8kTjMbPH5JULdAcO/TTYD6E93AsxnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TYUHVPpe;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50B4D606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50B4D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=TYUHVPpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=Z/fNg/Hl4BkQDJjktjuZm
	GdeH92EHicCIkP1ZA7SGaI=; b=TYUHVPped4erLqabMnF0ByiO8cSICWHZu7Hp9
	uYLbCCL4qp9HaLRjF7u86vlSWhtGoOyG0LYtXCBsWIIbyleHioKfEzDs5+0sOYK7
	3iEoMKEQxw1r51dpSHdZI6dlOjGncMW5HBjxCOWIg0IVEW8R10BYepCJLKO3qJfi
	zQgddg=
Received: from [127.0.1.1] (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAHgja9cQtrQycKAQ--.3352S2;
	Sun, 29 Nov 2026 08:28:45 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v8 0/2] arm64: dts: qcom: sm8750-lenovo-elden: add the
 Lenovo Legion Y700 Gen4
Date: Sun, 29 Nov 2026 08:28:45 +0800
Message-ID: <179591212561.1836549.12517250683871348187@mail.ustc.edu.cn>
In-Reply-To:
 <CAH2e8h5UCUz0hv203SsZROm_fTRptUzT96Y=ZBNozvD7ntweEg@mail.gmail.com>
References: <20261125091309.124354-1-xiaqinghuan@mail.ustc.edu.cn>
 <CAH2e8h5UCUz0hv203SsZROm_fTRptUzT96Y=ZBNozvD7ntweEg@mail.gmail.com>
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
X-CM-TRANSID:3pYKCgAHgja9cQtrQycKAQ--.3352S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUU5A7k0a2IF6F4UM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I
	6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY
	62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7V
	C2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28I
	cxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2
	IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUXVWUAwCIc40Y0x0EwIxGrwCI
	42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42
	IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280
	aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxU7LZ2DUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEC1wACsj

Hi Pengyu,

Thanks a lot, that is very generous.  I will not add a Co-developed-by
tag then; the cover letter will keep a reference to your original
submission ("[PATCH v2 0/2] Introduce Lenovo Legion Y700 Gen4",
2026-07-26) and credit the binding entry to you, which is also how the
current revision already phrases it.

No further work or involvement expected from you -- enjoy the rest.

Best wishes,
Qianhui

